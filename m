From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sweethome3d.*: opengl issue
Date: Fri, 12 Apr 2024 15:15:33 +0000
Message-ID: <303646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303646
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently sweethome3d seems to be broken on both x86_64-linux and aarch64-linux.
Issue is related to the opengl on both platforms
In case of x86_64 it can start at least and show a pop up notifying that there's problems with opengl

  Screenshot
![image](https://github.com/NixOS/nixpkgs/assets/72100551/7f25cad9-6500-4d84-a946-e7cdb64bb397)

on aarch64-linux(raspberry-pi5) it's stuck in trying to at least open

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build nixpkgs#sweethome3d.application
2. ./results/bin/sweethome3d

### Expected behavior
A working app with decent performance

### Notify maintainers
@edwtjo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240412.c85a09d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/c28qmrnhs78rmpy5gdfyxspb14bk47m2-source`
```
```console
ashuramaru@unsigned-int16:~/Documents/development/nixpkgs $ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/5dmcfzmk7n0488cjvl16zaynj9x2kacy-nix-info
copying path '/nix/store/5dmcfzmk7n0488cjvl16zaynj9x2kacy-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.20+rpt-rpi-2712, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Logs

[x86_64-linux.txt](https://github.com/NixOS/nixpkgs/files/14960490/x86_64-linux.txt)
[aarch64-linux.txt](https://github.com/NixOS/nixpkgs/files/14960491/aarch64-linux.txt)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303646
