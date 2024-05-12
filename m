From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: "winegstreamer: failed to create decodebin, are 64-bit GStreamer "base" plugins installed?" Seeing this error with Bottles when running a game
Date: Sun, 12 May 2024 06:46:07 +0000
Message-ID: <311004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311004
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running a game with Bottles, I am seeing this error.

![image](https://github.com/NixOS/nixpkgs/assets/7412443/71579709-f535-4a7d-9b50-2b3ed45f0576)

The effect of this is that no videos ingame are playing. From reading the error, I feel that there's some configuration that I'm missing or some base package that I need to add from the Nixpkgs repo. Please help

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open game "Disintegration"
2. Notice no videos playing
3. Check bottles logs and see this
![image](https://github.com/NixOS/nixpkgs/assets/7412443/e75fe964-de8f-4b70-8652-2923e6cd937f)


### Expected behavior
Videos work in game

### Notify maintainers

@SuperSamus I saw that you also spotted and fixed this here
https://github.com/NixOS/nixpkgs/issues/207641

Any help is appreciated 🙂

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05pre623656.f1010e0469db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311004
