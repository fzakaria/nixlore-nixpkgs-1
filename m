From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add haskell team to the `teams` of hackage-packages
Date: Thu, 12 Jun 2025 17:03:51 +0000
Message-ID: <416197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416197
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/412184 merged, `hasNoMaintainers` is printing a lot of noise with hackage-packages, because it doesn't have maintainers/teams attribute. According to the current maintenance status, the haskell team should be responsible for maintaining these packages.

Reproduce:

```
nix-repl> nixpkgs = import ./. { config.showDerivationWarnings = [ "maintainerless" ]; }       

nix-repl> nixpkgs.firefox
```

@NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416197
