From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Thu, 19 Sep 2024 12:33:16 +0000
Message-ID: <342369.c2360865142@nixpkgs.nixlore.dev>
In-Reply-To: <342369@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#issuecomment-2360865142
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks on the community builder with

```
error: build of '/nix/store/aa89767hvi12x4sapxpdm9fq761690af-postgresql-jit-16.4.drv' on 'ssh-ng://darwin-nixos?&' failed: derivation contains an illegal reference specifier 'doc'
error: builder for '/nix/store/aa89767hvi12x4sapxpdm9fq761690af-postgresql-jit-16.4.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/wiad4s44swxi9bxz74wzkm8xs56a2r61-postgis-3.4.2.drv' failed to build
```
