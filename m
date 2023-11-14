From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: fixup build by using cmake to 3.26 again
Date: Tue, 14 Nov 2023 07:14:34 +0000
Message-ID: <267297.c1809657156@nixpkgs.nixlore.dev>
In-Reply-To: <267297@nixpkgs.nixlore.dev>
References: <267297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267297#issuecomment-1809657156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> call some `generic.nix` with changed parameters

That [doesn't work](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/README.md#nix-parser-checks) by design in order to ensure cleaner API boundaries.

> use `package.override { ... }`

That does work :)
