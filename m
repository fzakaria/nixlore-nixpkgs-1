From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_5_10: no display output
Date: Sun, 27 Apr 2025 06:55:25 +0000
Message-ID: <402218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402218
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When i start the computer with Linux Kernel 5.10.236, i only see a black screen after boot.

### Steps to reproduce

1. Set `boot.kernelPackages = pkgs.linuxPackages_5_10;`
2. nixos-rebuild switch
3. reboot

### Expected behaviour

i see the desktop session login

### Screenshots

https://youtu.be/11UU5ET9oBA?si=dZ2DHvLPJwJAk80c&t=10

### Relevant log output

nothing. marked by ???

Log of multiple starts including working start at the end: [system-black-screen.txt](https://github.com/user-attachments/files/19928234/system-black-screen.txt)

### Additional context

I was testing different kernel versions to debug an amdgpu issue.

Not reproducible with:

- Linux 6.14.3
- Linux 6.13.7
- Linux 6.12.24
- Linux 6.6.87
- Linux 6.1.134
- Linux 5.15.180

AMD GPU

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.180, NixOS, 24.11 (Vicuna), 24.11.717296.5630cf13ccea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/402218
