From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build on riscv64 and ppc64
Date: Tue, 12 Mar 2024 22:38:46 +0000
Message-ID: <294508.c1992694633@nixpkgs.nixlore.dev>
In-Reply-To: <294508@nixpkgs.nixlore.dev>
References: <294508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294508#issuecomment-1992694633
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/qsjz5lqlp6bza8vlb6sjiwd91bdsiqjz-8040fa55a1cbc34dede3205a902095ecd26c21e3.patch.drv':
         specified: sha256-bQ7V9s6YqRVCWJHkdiFYqkNnNKjFbzDZf2orDjiYElE=
            got:    sha256-cysLY7KC+rmLNeKEE/DYTqMRqL7SSjBCRWuuZvU63zA=
error: 1 dependencies of derivation '/nix/store/wzicr7gcb6qqv387c50gpxlz26yhkq9g-systemd-255.2.drv' failed to build
```
