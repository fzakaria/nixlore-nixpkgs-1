From: "loic-roux-404" <loic-roux-404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux builder forced to host platform system instead of it's package variant
Date: Wed, 22 May 2024 20:50:54 +0000
Message-ID: <313784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313784
X-GitHub-Login: loic-roux-404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On Mac Silicon, Utilizing with nix-darwin, i've the folllowing :

```nix
{
    package = pkgs.darwin.linux-builder-x86_64;
}
```
2. I always get qemu-system-aarch64 as qemu binary and then an aarch64 linux builder

### Expected behavior
- uname -a should give x86-64_linux
- Qemu binary program in (https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/qemu-common.nix) should not be forced to hostPlatform system for this linux builder case

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Enzime

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/Users/loic/.nix-defexpr/channels/nixpkgs`
```

---

Did not find any issues related to this qemu program choice.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313784
