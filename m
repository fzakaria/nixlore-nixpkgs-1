From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mason: unbreak
Date: Mon, 13 Oct 2025 16:27:56 +0000
Message-ID: <425403.c3398209282@nixpkgs.nixlore.dev>
In-Reply-To: <425403@nixpkgs.nixlore.dev>
References: <425403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425403#issuecomment-3398209282
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther sure. I've ran `maintainers/scripts/haskell/regenerate-hackage-packages.sh` and updated the PR to also tell the date. I haven't checked which exact mason versions are affected, but looking at the history of `pkgs/development/haskell-modules/configuration-common.nix`, this doesn't seem to be an information usually added anyway. Also I haven't check if there's any upstream issue.
