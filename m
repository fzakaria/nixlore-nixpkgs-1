From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unbreak hopenpgp-tools
Date: Mon, 18 Dec 2023 15:15:45 +0000
Message-ID: <275209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275209
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs https://github.com/drduh/YubiKey-Guide/issues/370
Refs https://github.com/drduh/YubiKey-Guide/issues/406

## Description of changes

unbreak `hopenpgp-tools`

## Things done


```
$ nix build  .#legacyPackages.x86_64-linux.haskellPackages.hopenpgp-tools
$
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275209
base-commit: bd2e933a4ccab8d0a07c3f277096f6b91328fe9e
