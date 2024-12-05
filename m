From: "quesada" <quesada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mpv fails to play video after 24.11 update, amd hardware
Date: Thu, 05 Dec 2024 10:08:30 +0000
Message-ID: <362030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362030
X-GitHub-Login: quesada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Mpv fails to play video after 24.11 update, amd hardware

## Steps To Reproduce

Steps to reproduce the behavior:

1. mpv 'https://www.youtube.com/watch?v=wf48XDnXtKI'
2. instead of a window, you get:

 (+) Video --vid=1 (*) (vp9 1920x1080 60.000fps)
 (+) Audio --aid=1 --alang=eng (*) (opus 2ch 48000Hz)
File tags:
 Uploader: ThePrimeTime
 Channel_URL: https://www.youtube.com/channel/UCUyeluBRhGPCW4rPe_UvBZQ
[vo/gpu/drm] VT_GETMODE failed: Inappropriate ioctl for device
[vo/gpu/drm] Failed to set up VT switcher. Terminal switching will be unavailable.
did not find extension DRI_Mesa version 1
did not find extension DRI_IMAGE_DRIVER version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
did not find extension DRI_IMAGE_DRIVER version 1
failed to bind extensions
did not find extension DRI_Mesa version 1
failed to bind extensions
[vo/gpu] Failed to create GBM device.
[vo/gpu] Failed to setup GBM.
[vo/gpu] Failed to commit atomic request: No such file or directory

## Expected behavior

A video player window

## Additional context
This started happening after upgrading to 24.11

## Metadata
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.710194.f9f0d5c5380b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@AndersonTorres
@fpletz
@globin
@Ma27

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362030
