From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: fix `optional-dependencies.all` eval
Date: Sat, 19 Apr 2025 08:30:58 +0000
Message-ID: <399997.r2779911004@nixpkgs.nixlore.dev>
In-Reply-To: <399997@nixpkgs.nixlore.dev>
References: <399997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399997#pullrequestreview-2779911004
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe using `lib.fix` is preferable here.
See https://github.com/NixOS/nixpkgs/blob/c2ea6e13be4b441b7a5f78b24d89647a7ecee6d5/pkgs/development/python-modules/dask/default.nix#L77-L97 for example.
