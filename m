From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: digiKam can't find exiftool
Date: Mon, 05 Aug 2024 20:38:21 +0000
Message-ID: <332561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332561
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The following message appears whenever I start digiKam:

> ExifTool is not available in your digiKam installation or is not working correctly. Go to the digiKam settings and check the availability of the ExifTool binary file in the metadata section.
> Error message: ExifTool does not exists or exec permission is missing

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install digiKam from current unstable
2. Run digiKam

### Expected behavior

All tools necessary for digiKam should be in its derivation.

### Screenshots

![Screenshot from 2024-08-05 22-28-17](https://github.com/user-attachments/assets/440b709c-20ad-444c-a8a2-10abd4c0f669)

### Notify maintainers

@pbsds @emilazy @bnapolitano 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11pre661606.d04953086551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332561
