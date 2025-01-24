From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Fri, 24 Jan 2025 09:34:42 +0000
Message-ID: <374810.rc1928398480@nixpkgs.nixlore.dev>
In-Reply-To: <374810.rc1928394273@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev> <374810.rc1928394273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#discussion_r1928398480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix

The jax tests are not too bad. What tends to be unreliable is the tests in other packages that use `jax`.
The issue is that so many things are currently broken that it is tedious to separate regressions from overall noise...
