From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mise shell autocompletion fails
Date: Mon, 23 Sep 2024 00:25:20 +0000
Message-ID: <343832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343832
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to tab-complete mise, I get
```
$ mise <tab> 
Error: usage CLI not found. This is required for completions to work in mise.
See https://usage.jdx.dev for more information.

Error: usage CLI not found. This is required for completions to work in mise.
See https://usage.jdx.dev for more information.

Error: usage CLI not found. This is required for completions to work in mise.
See https://usage.jdx.dev for more information.
```
### Steps To Reproduce
Steps to reproduce the behavior:
Try to autocomplete mise command.

### Notify maintainers

@konradmalik

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(viraptor): `"home-manager-23.11.tar.gz, nixpkgs-23.11"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/viraptor/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343832
