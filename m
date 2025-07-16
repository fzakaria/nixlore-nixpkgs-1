From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mason: unbreak
Date: Wed, 16 Jul 2025 10:36:01 +0000
Message-ID: <425403.c3077970474@nixpkgs.nixlore.dev>
In-Reply-To: <425403@nixpkgs.nixlore.dev>
References: <425403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425403#issuecomment-3077970474
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the contribution!

Ideally you could run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` as part of your commit.

Also maybe you can put a date and the affected mason version in the comment. Bonus points for adding a link to an upstream issue about the restrictive upper bound.
