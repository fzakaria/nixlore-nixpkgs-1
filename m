From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neovide-0.13.0
Date: Sun, 26 May 2024 11:14:52 +0000
Message-ID: <314827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314827
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `neovide`

### Build log

[Link to build log gist](https://gist.github.com/ginkogruen/4f25e4b73cd4bc5795a120f901b87277)

### Additional context

If I remember correctly the 0.12.2 version was working (but don't rely on my memory).

### Notify maintainers

@ck3d

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-darwin"`
- host os: `Darwin 23.4.0, macOS 14.4.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.18.2`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314827
