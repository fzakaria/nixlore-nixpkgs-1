From: "Ithvr" <Ithvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nexusmods-app won't start .desktop file
Date: Sun, 09 Jun 2024 16:21:18 +0000
Message-ID: <318567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318567
X-GitHub-Login: Ithvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to start nexusmods-app outside of ruining the executable file directly in the nix store folder (from the console).
I do not have any shortcut in the start menu (in KDE), and there is no path setup in for the console.
I do see that the .desktop file do set itself up under .local/share/applications/, btu I am getting the impression that it only deals with the URL handler.

### Steps To Reproduce
Steps to reproduce the behavior:
1. See description  

### Expected behavior
Being able to start for a shortcut or path.

### Additional context
I have tested both the free and nonfree version

### Notify maintainers
@l0b0 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11pre636273.051f920625ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318567
