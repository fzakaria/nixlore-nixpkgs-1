From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lua-language-server-3.11.1 x86_64-darwin
Date: Thu, 10 Oct 2024 14:09:25 +0000
Message-ID: <347742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347742
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build lua-language-server on x86_64-darwin

### Build log

```
       > FAILED: luamake
       > ditto build/macos/bin/bootstrap luamake 1>/dev/null
       > /bin/sh: ditto: command not found
       > [36/37] Copy bee.lua/bootstrap/main.lua build/macos/bin/main.lua
       > FAILED: build/macos/bin/main.lua
       > ditto bee.lua/bootstrap/main.lua build/macos/bin/main.lua 1>/dev/null
       > /bin/sh: ditto: command not found
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/hfqhaqnbjzhiy01b412jgivvphjriax1-lua-language-server-3.11.1.drv'.
```

### Additional context

Discovered in downstream test https://github.com/nix-community/nixvim/pull/2399

### Notify maintainers

@figsoda @gepbird @sei40kr 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347742
