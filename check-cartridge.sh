#!/usr/bin/env bash
set -eu

usage() {
    printf '%s\n' 'Usage: bash check-cartridge.sh [--root ABSOLUTE_PATH]' \
        'Inspect a Linux Plex or Jellyfin installation without changing it.' \
        'Use --root to inspect a mounted Linux filesystem.'
}

root=
case "${1:-}" in
    '') [[ $# -eq 0 ]] || { usage >&2; exit 2; } ;;
    -h|--help) [[ $# -eq 1 ]] || { usage >&2; exit 2; }; usage; exit 0 ;;
    --root)
        if [[ $# -ne 2 || "$2" != /* || ! -d "$2" ]]; then
            usage >&2
            exit 2
        fi
        root="${2%/}"
        ;;
    *) usage >&2; exit 2 ;;
esac

is_cartridge() {
    [[ -f "$1" && -r "$1" ]] &&
        head -c 4096 -- "$1" | LC_ALL=C grep -aFq 'PLEXBEAM CARTRIDGE'
}

found=false
for base in /usr/lib/plexmediaserver /usr/lib/plexmediaserver/Resources; do
    transcoder="$root$base/Plex Transcoder"
    [[ -x "$transcoder" && -f "$transcoder" ]] || continue
    found=true
    if is_cartridge "$transcoder"; then
        printf '%s\n' 'Plex: cartridge detected.'
        if [[ -x "$transcoder.real" && -f "$transcoder.real" ]] &&
            ! is_cartridge "$transcoder.real"; then
            printf '%s\n' 'Plex: executable local transcoder backup found.'
        else
            printf '%s\n' 'Plex: executable local transcoder backup could not be verified.'
        fi
    else
        printf '%s\n' 'Plex: transcoder found. Cartridge marker was not detected.'
    fi
    break
done

jellyfin_shim="$root/opt/plexbeam/cartridge-active.sh"
if is_cartridge "$jellyfin_shim"; then
    found=true
    printf '%s\n' 'Jellyfin: cartridge shim found. Check the FFmpeg path in Jellyfin.'
fi

for transcoder in "$root"/usr/lib/jellyfin-ffmpeg*/ffmpeg; do
    [[ -x "$transcoder" && -f "$transcoder" ]] || continue
    found=true
    printf '%s\n' 'Jellyfin: executable FFmpeg found.'
    break
done

if [[ "$found" == false ]]; then
    printf '%s\n' 'No Plex or Jellyfin transcoder was detected in the standard Linux paths.'
    exit 1
fi
