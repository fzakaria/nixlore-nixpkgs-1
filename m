From: "CyberDruga" <CyberDruga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chatterino2: no window decoration in Gnome on non NixOS
Date: Tue, 01 Oct 2024 05:22:31 +0000
Message-ID: <345644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345644
X-GitHub-Login: CyberDruga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Building Chatterino2 on Gnome in a non NixOS system gives me an application that doesn't have window decorations in any of it's windows.

### Steps To Reproduce
Steps to reproduce the behavior:
1. in any Gnome system that isn't NixOS ( haven't tested on nixos with gnome itself ) install chatterino2 either by nix-env, nix-shell, or with home-manager

### Expected behavior
I expect that the application could have window decorations.
I know Gnome has that whole thing about expecting applications to provide the window decoration, but I've heard that there are ways to make it happen. Sorry in advance if that's not really the case.

### Screenshots
Here's a side by side print of a working chatterino application (left) against the one installed through home-manager (right):
![image](https://github.com/user-attachments/assets/9fd8ecc5-83b0-4bea-bf24-e54b963f1580)

In here you can see that even in other windows, like the config screen, also has no window decorations.
![image](https://github.com/user-attachments/assets/caac8f2c-4e6b-4d95-885d-e0d31a100fbb)

### Additional context
I'm using Nobara Linux 40, Gnome 46.4, and I've installed this in a fresh install of Home-Manager so I can learn Nix and migrate to NixOS in the future.

I have tested with different versions of nix repos and still no luck

### Notify maintainers
@rexim @0Supa 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0-201.fsync.fc40.x86_64, Nobara Linux, 40 (GNOME Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.1`
 - channels(root): `"home-manager, nixpkgs, oldnix-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345644
