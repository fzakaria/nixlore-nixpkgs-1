From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] haskellPackages: update stackage and hackage
Date: Thu, 05 Dec 2024 12:23:14 +0000
Message-ID: <354270.c2520175383@nixpkgs.nixlore.dev>
In-Reply-To: <354270@nixpkgs.nixlore.dev>
References: <354270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354270#issuecomment-2520175383
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git log origin/staging-next..origin/haskell-updates` are just Haskell-related changes now, so we should be good to re-enable the Hydra jobset soon. Then we should be able to work on release stabilisation as normal, but also “offline” compilation on the branch should at least no longer require bootstrapping nixpkgs yourself…
