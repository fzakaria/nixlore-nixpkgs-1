From: "TheMaxMur" <TheMaxMur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spectacle not working
Date: Sat, 06 Apr 2024 03:53:43 +0000
Message-ID: <302002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302002
X-GitHub-Login: TheMaxMur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After `nixos-rebuild switch` spectacle not working in Plasma6 (KDE6)

Spectacle logs:
```
Remember requesting the interface on your desktop file: X-KDE-Wayland-Interfaces=zkde_screencast_unstable_v1
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
kpipewire_record_logging: VAAPI: Display initialized
kpipewire_record_logging: VAAPI: API version 1 . 21
kpipewire_record_logging: VAAPI: Intel iHD driver for Intel(R) Gen Graphics - 23.3.5 () in use for device "/dev/dri/renderD128"
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
kpipewire_record_logging: VAAPI: Display initialized
kpipewire_record_logging: VAAPI: API version 1 . 21
kpipewire_record_logging: VAAPI: Intel iHD driver for Intel(R) Gen Graphics - 23.3.5 () in use for device "/dev/dri/renderD128"
kpipewire_record_logging: VAAPI: Fail to get RC attribute from the 14 6 of the device "/dev/dri/renderD128"
kpipewire_record_logging: VAAPI: Fail to get RC attribute from the 14 8 of the device "/dev/dri/renderD128"
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
kpipewire_record_logging: VAAPI: Display initialized
kpipewire_record_logging: VAAPI: API version 1 . 21
kpipewire_record_logging: VAAPI: Intel iHD driver for Intel(R) Gen Graphics - 23.3.5 () in use for device "/dev/dri/renderD128"
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_21
libva info: va_openDriver() returns 0
kpipewire_record_logging: VAAPI: Display initialized
kpipewire_record_logging: VAAPI: API version 1 . 21
kpipewire_record_logging: VAAPI: Intel iHD driver for Intel(R) Gen Graphics - 23.3.5 () in use for device "/dev/dri/renderD128"
Screenshot request failed: "The process is not authorized to take a screenshot"
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Plasma6 (KDE6)
2. nixos-rebuild switch
3. spectacle -r

### Expected behavior
This should work. There is an assumption that the desktop file is to blame.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240403.08b9151`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wx38bcq0bi8xhia8yq21syxlkf65fk4j-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302002
