From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: standardnotes 3.181.23 is just a blank window with almost all of the UI missing
Date: Tue, 02 Jan 2024 04:39:56 +0000
Message-ID: <278191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278191
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I open standardnotes, I get a blank window with no UI except for the top menu bar.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open standardnotes

### Expected behavior
I expected standardnotes to have a UI.

### Screenshots
![Blank standardnotes window](https://github.com/NixOS/nixpkgs/assets/6477010/63733ed1-9eb0-4381-9f48-7811b56ac393)


### Additional context

I've confirmed that this issue is still present if I backport standardnotes 3.183.22, the latest upstream version.

If I build a modified derivation that uses the upstream AppImage instead of nixpkgs' electron (essentially, the exact same changes I made in https://github.com/NixOS/nixpkgs/pull/247061), the issue is resolved, so this does seem to be related to nixpkgs electron in some way.

### Notify maintainers

@M-Gregoire @chuangzhu @squalus 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67-rt20, NixOS, 24.05 (Uakari), 24.05.20231230.b0d36bd`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/278191
