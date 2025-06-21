From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Sat, 21 Jun 2025 12:05:11 +0000
Message-ID: <418719.r2947747567@nixpkgs.nixlore.dev>
In-Reply-To: <418719@nixpkgs.nixlore.dev>
References: <418719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418719#pullrequestreview-2947747567
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Make sure to run the formatter on the changed files.

`hackage-packages.nix` shouldn't be updated manually. Edit `configuration-hackage2nix/broken.yaml` and run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` instead.
