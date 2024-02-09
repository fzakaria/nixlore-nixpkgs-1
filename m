From: "T13nou" <T13nou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardware bug with Logitech 4K Brio Webcam - Microphone not working on resume
Date: Fri, 09 Feb 2024 09:05:53 +0000
Message-ID: <287440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287440
X-GitHub-Login: T13nou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Hi !

With the Logitech 4K Brio Webcam, the sleep/resume make the microphone part of the webcam not starting. A reboot is needed to make it work again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Webcam microphone working OK
2. Go to sleep
3. Resume
4. Webcam microphone not working

### Expected behavior
I expect it to work after resume

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
NixOS stable 23.11 with latest Kernel 6.7.3

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11.4030.9f2ee8c91ac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287440
