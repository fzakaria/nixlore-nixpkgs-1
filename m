From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [25.05] Alt+Arrow suddenly changes TTY
Date: Fri, 04 Jul 2025 08:09:38 +0000
Message-ID: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to me that since nixos-25.05, the key combination(s) `Alt+Arrow key` changes the TTY.

And indeed, my keymaps (`de`) show that:

```
$  sudo dumpkeys  | grep cr_Console
        alt     keycode 105 = Decr_Console    
        alt     keycode 106 = Incr_Console   
```

But why? This seems to have changed since 24.11 and there's AFAICS no documentation about this (breaking) change in the changelog. And especially there's no documentation how to revert to the old behaviour (simple don't do that... Ctrl+Alt+F1.. is sufficient 😆 )

---

Pinging some people that have contributed to `nixos/modules/config/console.nix`: @K900 @msanft because I don't know who would be the right one here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422331
