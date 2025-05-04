From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam: clip exporter fails
Date: Sun, 04 May 2025 16:12:28 +0000
Message-ID: <404146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404146
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When exporting a steam clip it fails with error 2

### Steps to reproduce

Take a clip with steam's clip feature, and go to export it. It fails with error 2

### Expected behaviour

the clip is exported

### Screenshots

_No response_

### Relevant log output

```console
Desktop state changed: desktop: { pos:    0,   0 size: 3840,1080 } primary: { pos:    0,   0 size: 1920,1080 }
Caching cursor image for left_ptr, size 32x32, serial 3, cache size = 0
reaping pid: 24398 -- steam
avcodec_get_hw_config Hardware CUDA failed.
avcodec_get_hw_config Hardware CUDA failed.
Attempting to save a clip to clip_3241660_20250503_022639 from background, timeline_324166020250502_055516[5695030] to timeline_324166020250502_055516[5707029]: 1 timelines, NOT including current, BACKGROUND recording
   ...save successful
Starting export preview of clip clip_3241660_20250503_022639
Exporting/previewing from MPD files /mnt/games/SteamRecordings/clips/clip_3241660_20250503_022639/video/bg_3241660_20250502_055530/session.mpd
[preview] Starting for export
[preview] Completed for file (3ms)
Preview finished
Starting export preview of clip clip_3241660_20250503_022639
Exporting/previewing from MPD files /mnt/games/SteamRecordings/clips/clip_3241660_20250503_022639/video/bg_3241660_20250502_055530/session.mpd
[preview] Starting for export
[preview] Completed for file (3ms)
Preview finished
Starting export of clip clip_3241660_20250503_022639
Exporting/previewing from MPD files /mnt/games/SteamRecordings/clips/clip_3241660_20250503_022639/video/bg_3241660_20250502_055530/session.mpd
[export] Starting for file: /home/redhawk/Videos/R-E-P-O- - 2025-05-02 10-26-31 PM.mp4
[export] Failed to make initial encoder
Export failed with error code Failure
Starting export of clip clip_3241660_20250503_022639
Exporting/previewing from MPD files /mnt/games/SteamRecordings/clips/clip_3241660_20250503_022639/video/bg_3241660_20250502_055530/session.mpd
[export] Starting for file: /home/redhawk/Videos/R-E-P-O- - 2025-05-02 10-26-31 PM.mp4
[export] Failed to make initial encoder
Export failed with error code Failure
```

### Additional context

This works flawlessly on windows but not nixos

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.20250429.b000159`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/9s6w9w0qkgrn6g9hxj6q3isbwbhnibxm-source`
```

### Notify maintainers

@Atemu @K900 @mkg20001 @jagajaga

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404146
