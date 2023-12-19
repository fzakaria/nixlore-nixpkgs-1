From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hopengpg-tools: Unmark broken
Date: Tue, 19 Dec 2023 13:26:51 +0000
Message-ID: <275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275414
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/drduh/YubiKey-Guide/issues/370
https://github.com/drduh/YubiKey-Guide/issues/406


## Things done

```
$ nix build  .#legacyPackages.x86_64-linux.haskellPackages.hopenpgp-tools
$
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/275414
base-commit: 233c67e6c55fa92a1eaa61719ac1489f0fb1096f
