From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbound tries to configure NetworkManager dns with a deprecated option
Date: Wed, 06 Dec 2023 15:14:16 +0000
Message-ID: <272489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272489
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unbound with `resolveLocalQueries` tries to set `networkmanager.dns = "unbound"` [here](https://github.com/NixOS/nixpkgs/blob/30d709aa1b9d620351fb457e6ed805a0d4908774/nixos/modules/services/networking/unbound.nix#L210C4-L210C38), but it's no longer a valid option
```
NetworkManager[1558]: <warn>  [1701874566.5971] dns-mgr: init: ns mode 'unbound' was removed. Update your configuration
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272489
