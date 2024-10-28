From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gwenview does not open AVIF or JXL anymore
Date: Mon, 28 Oct 2024 11:07:37 +0000
Message-ID: <351863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351863
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gwenview stopped opening AVIF or JXL formats. When I set up NixOS a few weeks back I believe this still worked as I used it quite often.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open AVIF or JXL.
2. See error

### Expected behavior
Gwenview supports AVIF and JXL.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I have `kdePackages.kimageformats` in `environment.systemPackages`.
When I open a JPG and press Ctrl+Shift+S to save it into a different format, WebP is available but AVIF nor JXL are in the list of supported formats.
In https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/frameworks/kimageformats/default.nix I see that `libjxl` and `libavif` are in `extraBuildInputs` but somehow that doesn't help?

### Notify maintainers

@ttuegel

### Metadata

---

- system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241023.2768c7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/lsy6c2f9alj2gkjj36h754kk63x6701l-source`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351863
