From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VS Code show blank transparent dialog (Wayland) & show wrong color (X11)
Date: Fri, 12 Jul 2024 08:48:28 +0000
Message-ID: <326510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326510
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I use VS Code, and sometimes I get transparent dialog if I open some dialog (look like open Help > About). And I get wrong color with Gruvbox theme in X11 session, but it look normal in Wayland.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open VS Code (in X11 or Wayland)
2. Wrong color appear (in X11)
3. Open some features, dialog appear, and it appear with blank transparent dialog

### Expected behavior
It run flawlessly

### Screenshots
Wrong color in X11
![image](https://github.com/user-attachments/assets/d1939709-67c6-46ea-914a-f9c0bcc82f0b)

Show blank transparent dialog in Wayland
![image](https://github.com/user-attachments/assets/40b50851-d49e-4bd2-83b9-da7577b5103f)

### Additional context
I haven't idea to fix it. I wish it fixed soon as possible

### Notify maintainers
@eadwu @Synthetica9 @bobby285271 @JohnRTitor

### Metadata
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux
copying path '/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240709.feb2849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326510
