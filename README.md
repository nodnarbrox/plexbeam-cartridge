# PlexBeam Cartridge

PlexBeam sends video transcodes from a Plex or Jellyfin server to a remote GPU. The cartridge runs on the media server. It forwards supported transcodes to the worker and can fall back to local transcoding if the worker is unavailable.

## Check a Linux server

Run this in a shell on the Linux machine that hosts Plex or Jellyfin:

```bash
bash check-cartridge.sh
```

The checker looks for common native Plex and Jellyfin installations and reports whether it finds the cartridge and a local transcoder. It needs no administrator privileges and makes no changes or network requests. A Docker install, custom path, or restricted file permissions may prevent detection. A detected installation still needs a playback test to confirm that it can reach the worker.

## Try the cartridge

The **$25 assisted pilot** covers one Plex or Jellyfin server and one playback stream in a scheduled session of up to two hours. The pilot includes the cartridge package, a private GPU worker, installation help and a playback test on your setup. Share your server model, operating system, and playback device so we can check compatibility before booking.

- [Request a PlexBeam pilot](https://plexbeam.pages.dev/contact/?topic=paid-pilot)
- [Read how remote transcoding works](https://plexbeam.pages.dev/blog/how-remote-gpu-transcoding-works/)
