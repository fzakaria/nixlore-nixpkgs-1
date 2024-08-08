From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: fix darwin and more broadly clang builds
Date: Thu, 08 Aug 2024 06:51:51 +0000
Message-ID: <330670.c2275079152@nixpkgs.nixlore.dev>
In-Reply-To: <330670@nixpkgs.nixlore.dev>
References: <330670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330670#issuecomment-2275079152
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that all packages marked as "new build failures" on `aarch64-darwin` are already present on `master` (mostly due to `error: Package ‘pmix-5.0.3’ in [...]/pkgs/development/libraries/pmix/default.nix:82 is not available on the requested hostPlatform`)
