From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reaper's "Show REAPER resource path in finder/explorer" button is non-functional
Date: Sat, 14 Sep 2024 06:16:26 +0000
Message-ID: <341752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341752
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The "Show REAPER resource path in finder/explorer" button under Options does not launch a file manager.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a Reaper project
2. Click "Show REAPER resource path in finder/explorer" under Options in the top menu
3. See that no file manager is opened.

### Expected behavior
I would expect my configured file manager (Files/Nautilus, since I'm using gnome) to open.

### Additional context
I attempted to run reaper from the terminal to capture relevant errors, but clicking the button just silently fails.

### Notify maintainers
@ilian @orivej @uniquepointer @viraptor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[pancaek@pancake-pc:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.05 (Uakari), 24.05.20240815.c3d4ac7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/7sprarsdfz9qcd7859phvr9nvhi14mri-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341752
