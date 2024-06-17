From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCodium broken on MacOS
Date: Mon, 17 Jun 2024 09:23:00 +0000
Message-ID: <320494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320494
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
VSCodium is broken on MacOS (aarch64-darwin) since #318059.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:NixOS/nixpkgs/ea39ec3c81622e2b6b431f81017bbafdb3cd35cc#vscodium`
2. Fails to start with this popup: see screenshot below

### Expected behavior
VSCodium should start.
As with the previous version: `nix run github:NixOS/nixpkgs/a3f79fe0b1669401d26f8476ff8fc31944b95e1b#vscodium`

### Screenshots
https://github.com/NixOS/nixpkgs/assets/50499906/f3b3f0bc-635a-4e49-b341-92ae47adc2c0
```plain
"VSCodium" is damaged and can't be opened.
This file was downloaded on an unknown date.
```
### Additional context

The manually downloaded version `1.90.0.24158` from https://github.com/VSCodium/vscodium/releases/tag/1.90.0.24158 works as expected.

I sadly have no idea how to further debug this...

### Notify maintainers

@ludovicopiero
@bobby285271
@Synthetica9

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"aarch64-darwin"`
- host os: `Darwin 23.5.0, macOS 14.5`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.20.3`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320494
