From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: realvnc-vnc-viewer
Date: Fri, 12 Apr 2024 18:17:17 +0000
Message-ID: <303675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303675
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `realvnc-vnc-viewer`

### Build log
```
VNC-Viewer> trying https://downloads.realvnc.com/download/file/viewer.files/VNC-Viewer-7.5.1-Linux-x64.rpm
VNC-Viewer>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
VNC-Viewer>                                  Dload  Upload   Total   Spent    Left  Speed
VNC-Viewer>   0  2111    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
VNC-Viewer> curl: (22) The requested URL returned error: 405
VNC-Viewer> error: cannot download VNC-Viewer-7.5.1-Linux-x64.rpm from any mirror
error: builder for '/nix/store/h9ds1ygxwblwla3sfy758y5b79558aw6-VNC-Viewer-7.5.1-Linux-x64.rpm.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://downloads.realvnc.com/download/file/viewer.files/VNC-Viewer-7.5.1-Linux-x64.rpm
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0  2111    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 405
       > error: cannot download VNC-Viewer-7.5.1-Linux-x64.rpm from any mirror
       For full logs, run 'nix log /nix/store/h9ds1ygxwblwla3sfy758y5b79558aw6-VNC-Viewer-7.5.1-Linux-x64.rpm.drv'.
error: 1 dependencies of derivation '/nix/store/gqb4f0jcyqkjps5c44wiv3xic1i4638l-realvnc-vnc-viewer-7.5.1.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@emilytrau @jackyliu16

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303675
