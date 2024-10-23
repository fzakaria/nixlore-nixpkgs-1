From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't use other CLI tools from Genymotion, such as genyshell, etc
Date: Wed, 23 Oct 2024 13:23:43 +0000
Message-ID: <350709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350709
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Other tools shipped by default with Genymotion can't accessed

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add Genymotion to system
2. Call `genyshell` from terminal
3. Command output say "genyshell: command not found"

### Expected behavior
`genyshell` can executed if Genymotion is installed

### Screenshots
![image](https://github.com/user-attachments/assets/6a9eab91-3233-4595-91d1-3c1728f18740)

![image](https://github.com/user-attachments/assets/c27fe700-b38c-41c3-b0cf-7b84f07cb4b0)
I install Genymotion on my system

### Additional context
I wish I can launch my emulator from command line

### Notify maintainers
@puffnfresh

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux
copying path '/nix/store/ncv68hjnidcd2bm5abkhklrijhn0cgn6-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241020.1997e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350709
