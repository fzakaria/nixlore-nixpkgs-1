From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.z3-solver: rename from z3
Date: Wed, 06 Dec 2023 07:20:46 +0000
Message-ID: <271924.c1842226695@nixpkgs.nixlore.dev>
In-Reply-To: <271924@nixpkgs.nixlore.dev>
References: <271924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271924#issuecomment-1842226695
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found more files that need to be switched.

```
pkgs/development/compilers/solc/default.nix
pkgs/development/python-modules/qiskit-terra/default.nix
pkgs/tools/security/amoco/default.nix
```

`z3` is too short and hard to find.
I wish there were a command to find the reverse dependencies.
