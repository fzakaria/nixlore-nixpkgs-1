From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.adblock2privoxy: unbreak
Date: Mon, 09 Jun 2025 17:02:39 +0000
Message-ID: <415307.c2956376028@nixpkgs.nixlore.dev>
In-Reply-To: <415307@nixpkgs.nixlore.dev>
References: <415307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415307#issuecomment-2956376028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` on this branch. Then we can properly backport the change with cherry-pick after merge.
