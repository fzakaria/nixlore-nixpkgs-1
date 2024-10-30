From: "forest-cat" <forest-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireplumber extraConfig does not write a config
Date: Wed, 30 Oct 2024 19:02:47 +0000
Message-ID: <352440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352440
X-GitHub-Login: forest-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Setting `wireplumber.extraConfig` does not write a config file

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set options for `wireplumber.extraConfig`
2. Rebuild
3. Nothing happens

### Expected behavior
Nix should write a wireplumber config

### Additional context
```nix
    wireplumber.extraConfig.wireplumber = {
      "wireplumber.settings"."device.routes.default-sink-volume" = "0.0";
      "wireplumber.settings"."device.routes.default-source-volume" = "0.0";
    };

```
### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.05 (Uakari), 24.05.20241014.c0b1da3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wdk3xa0vwx7swjdl1samf1bccvyyzfc1-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352440
