From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ladybird: Browser doesn't work
Date: Mon, 21 Oct 2024 15:28:34 +0000
Message-ID: <350266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350266
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to load a webpage, it doesn't appear a webpage loading attempt is even made.

[ladybird.log](https://github.com/user-attachments/files/17463262/ladybird.log)

### Steps To Reproduce
Steps to reproduce the behavior:

1. `nix run nixpkgs#ladybird
2. Try to load any webpage (e.g. `https://example.com`)
3. It doesn't load

### Expected behavior

I expected to see https://example.com

### Screenshots

N.A.

### Additional context

N.A.

### Notify maintainers

@fgaz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ took 40s
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3, NixOS, 24.11 (Vicuna), 24.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/y5k9hx0ch578qsizi9p4d310f6b4vhfc-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350266
