From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Hopenpgp tools release 23.11
Date: Sat, 06 Jan 2024 08:48:13 +0000
Message-ID: <279115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279115
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreak hopenpgp-tools in nixos-23.11.

Backport of 5a098d2cb6db1815c62f76fdf6a159c121f3225a

```
[motiejus@fwminex:~/code/nixpkgs]$ nix build  .#legacyPackages.x86_64-linux.haskellPackages.hopenpgp-tools 

[motiejus@fwminex:~/code/nixpkgs]$ result/bin/hop --help |& head -2
hop (hopenpgp-tools) 0.23.8
Copyright (C) 2012-2023  Clint Adams
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279115
base-commit: f6c220abd4a0c5ee47066501b64a2e750e4d9744
