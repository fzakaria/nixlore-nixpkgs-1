From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_24: 2.24.7 -> 2.24.8
Date: Thu, 26 Sep 2024 09:33:48 +0000
Message-ID: <344601.c2376441358@nixpkgs.nixlore.dev>
In-Reply-To: <344601@nixpkgs.nixlore.dev>
References: <344601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344601#issuecomment-2376441358
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like maybe a make parallelism bug on OfBorg?

```
env: 'src/nix/nix': No such file or directory
env: 'src/nix/nix': No such file or directory
make: *** [doc/manual/local.mk:120: doc/manual/nix.json] Error 127
make: *** Waiting for unfinished jobs....
make: *** [doc/manual/local.mk:124: doc/manual/conf-file.json] Error 127
env: 'src/nix/nix': No such file or directory
make: *** [doc/manual/local.mk:138: doc/manual/xp-features.json] Error 127
```
