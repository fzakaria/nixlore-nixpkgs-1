From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i915 doesn't work in Linux 6.6.0
Date: Fri, 03 Nov 2023 09:11:54 +0000
Message-ID: <265187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265187
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`linuxPackages_latest` on NixOS 23.05 now ships with Linux 6.6.0. This results in a non-booting system for my Tuxedo laptop with Intel GPU, because the system hangs after loading the kernel module.

I'm pretty sure this will be fixed with 6.6.1, so there's probably nothing to be done here except waiting. I'm just leaving this here for people to find it.

My GPU is:
```
00:02.0 VGA compatible controller [0300]: Intel Corporation TigerLake-LP GT2 [Iris Xe Graphics] [8086:9a49] (rev 01) (prog-if 00 [VGA controller]
```
### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/37907/d68f5fa3-d3ab-4519-b19a-c89b26d000e4)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 23.05 (Stoat), 23.05.20231027.1a3c95e`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `""`
 - channels(julian): `""`
 - nixpkgs: `not found`
```
(PS. This is not the version that fails, because that doesn't boot.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265187
