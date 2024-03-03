From: "madorian" <madorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why do I get GRUB 452 Pointer out of range when upgrading to 23.11?
Date: Sun, 03 Mar 2024 15:29:04 +0000
Message-ID: <293038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293038
X-GitHub-Login: madorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm unable to boot with grub after upgrading to 23.11

I notice the grub installed is an RC. Any way to upgrade to the non-RC?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot
2. Failboat
3. Harakiri

### Expected behavior
Boot

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/10106206/8f7ec7c6-63db-4493-80a3-6acc3f5a07cf)


### Additional context
This actually knocked out my entire station, cause this GRUB is not able to boot any of my operating systems on any drive. 

I reported the issue to discord: 
https://discourse.nixos.org/t/why-do-i-get-grub-452-pointer-out-of-range-when-upgrading-to-23-11/40408/8
Also a thread here where I ask how to install GRUB from unstable, which is actually non-RC
https://discourse.nixos.org/t/how-can-i-get-the-latest-version-of-grub/40500/4
### Notify maintainers

@samueldr 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.79, NixOS, 23.11 (Tapir), 23.11.4761.5bf1cadb72ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, musnix, nixos-23.11"`
 - channels(b0ef): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293038
