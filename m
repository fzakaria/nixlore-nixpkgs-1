From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: Could not load OpenSSL
Date: Fri, 23 Aug 2024 09:30:33 +0000
Message-ID: <336736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336736
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When use `bundle` commands, it prompts
```
Could not load OpenSSL.
You must recompile Ruby with OpenSSL support.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `ruby` package.
2. Run `bundle init && bundle add rake`
3. See error.

### Expected behavior
Adds gem dependencies as expected.

### Screenshots

### Additional context
I often use bundle commands, but this error only happens recently. The `ruby_3_3` package seems good.

### Notify maintainers

@vrthra @manveru

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.105, NixOS, 24.05 (Uakari), 24.05.3999.c42fcfbdfeae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336736
