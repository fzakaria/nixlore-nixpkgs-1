From: "stanleyj-edsn" <stanleyj-edsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/windowManager.exwm: cannot download exwm package
Date: Wed, 18 Jun 2025 13:48:54 +0000
Message-ID: <417854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417854
X-GitHub-Login: stanleyj-edsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When doing a rebuild-switch for 25.05 as of 18-6-2025, the exwm source package is no longer available on elpa.

### Steps to reproduce

run 25.05.20250617.36ab78d and enable the exwm window manager.

### Expected behaviour

Nixpkgs pointing to a downloadable recent version of exwm

### Screenshots

_No response_

### Relevant log output
```console

building the system configuration...
error: builder for '/nix/store/zbis8an6zv38gr65hw9r88flxi2xmn4w-exwm-0.33.0.20250319.185706.tar.drv' failed with exit code 1;
       last 25 log lines:
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       >
       > trying https://elpa.gnu.org/devel/exwm-0.33.0.20250319.185706.tar.lz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download exwm-0.33.0.20250319.185706.tar from any mirror
       For full logs, run:
         nix log /nix/store/zbis8an6zv38gr65hw9r88flxi2xmn4w-exwm-0.33.0.20250319.185706.tar.drv
error: 1 dependencies of derivation '/nix/store/v5in647idckzig07hgv2imgwfnlkz1vr-emacs-exwm-0.33.0.20250319.185706.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3zzivzgg3zz3b90mzhy56bp75vnac2iz-emacs-with-packages-30.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b458krnb8db5495v0z1isp91i3gmb6pn-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rljibbsgyhwj7b8lm3gjcs8icpjmq9kg-xsession.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b86xzyvlkranxp2wb74x26hmy31kph13-nixos-system-nixos-test-25.05.20250617.36ab78d.drv' failed to build
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.29, NixOS, 25.05 (Warbler), 25.05.20250521.cd2812d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"` <- not in use, using flake!
 - nixpkgs: `/nix/store/4kbgcrj2lq7xhsii0gsyn401669bfm71-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417854
