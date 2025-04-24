From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] fcgi: 2.4.2 -> 2.4.5
Date: Thu, 24 Apr 2025 13:22:01 +0000
Message-ID: <401385.c2827618948@nixpkgs.nixlore.dev>
In-Reply-To: <401385@nixpkgs.nixlore.dev>
References: <401385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401385#issuecomment-2827618948
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401385`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- valum

  :white_check_mark: 14 packages built:

- fcgi
- fcgiwrap
- fileshelter
- haskellPackages.fastcgi
- haskellPackages.fastcgi.doc
- haskellPackages.happstack-fastcgi
- haskellPackages.happstack-fastcgi.doc
- lms
- mapcache
- mapserver
- qgis
- qgis-ltr
- shibboleth-sp
- wt (wt4)

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mapcache

  :white_check_mark: 7 packages built:

- fcgi
- haskellPackages.fastcgi
- haskellPackages.fastcgi.doc
- haskellPackages.happstack-fastcgi
- haskellPackages.happstack-fastcgi.doc
- mapserver
- shibboleth-sp

---

UPDATED: `mapcache` was broken on aarch64-darwin for a while: https://hydra.nixos.org/job/nixpkgs/trunk/mapcache.aarch64-darwin (#401474)
