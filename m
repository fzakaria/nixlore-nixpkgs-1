From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cheat: incorrect zsh completion functions
Date: Fri, 11 Oct 2024 13:22:07 +0000
Message-ID: <347925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347925
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Zsh completion function provided by [cheat/cheat](https://github.com/cheat/cheat) upstream has some problem. I address it in [cheat/cheat#756](https://github.com/cheat/cheat/pull/756) but the maintainer has not replied yet.

Should we fix the problem in Nixpkgs side? So long I've used [an overlay](https://github.com/rennsax/dotfiles/blob/a557a43e4ab04061e59f1d1e055399c22a21863c/overlays/default.nix#L3-L5) to achieve this.

### Notify maintainers

@Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7pj89i5nz4c3w983d759likgf47grmn6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347925
