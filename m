From: "rp1231" <rp1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to open as root in the nemo file manager on nixos cinnamon DE
Date: Thu, 11 Apr 2024 02:29:15 +0000
Message-ID: <303263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303263
X-GitHub-Login: rp1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to open as root in the nemo file manager on nixos cinnamon DE.
It asks for the password but then nothing happens

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open the folder you want to open as root in nemo
2. Right click on the blank area
3. Select the open as root option

### Expected behavior
A new nemo window should open with root priviledges

### Screenshots

![Screenshot from 2024-04-11 07-25-02](https://github.com/NixOS/nixpkgs/assets/47380919/ffa2287c-5ad9-4a87-9af6-bf08c905ed3c)

### Additional context
Nemo doesn't open when I click on the open folder in the downloads page in firefox as well

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5511.f091af045dff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303263
