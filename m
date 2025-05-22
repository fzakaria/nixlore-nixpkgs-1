From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.amazonka-s3-streaming: Use source from hackage
Date: Thu, 22 May 2025 16:46:25 +0000
Message-ID: <409098.c2901909823@nixpkgs.nixlore.dev>
In-Reply-To: <409098@nixpkgs.nixlore.dev>
References: <409098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409098#issuecomment-2901909823
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is still marked as broken, so we'd need to unbreak to actually build it.

You can either target this PR at the `haskell-updates` branch and this will be automatically unbroken when somebody runs `maintainers/scripts/haskell/unbreak.nu` the next time - or you could keep it at master, but remove it from `configuration-hackage2nix/broken.yaml` and then run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast`.
