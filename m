From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.*.yesod-csp: unbreak
Date: Wed, 12 Jun 2024 07:35:32 +0000
Message-ID: <318916.c2162314880@nixpkgs.nixlore.dev>
In-Reply-To: <318916@nixpkgs.nixlore.dev>
References: <318916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318916#issuecomment-2162314880
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @pSub, I would have preferred if you had waited for a review on this PR. For one we would have asked you to redirect the merge to haskell-updates, secondly we would have told that you didn’t edit the automatically generated hackage-packages.nix correctly. You forgot to remove the `hydraPlatforms = lib.platforms.none;` so now there is no hydra job for the package you fixed.
Also `haskellPackages.yesod-csp` is a better prefix for the commit message because it let’s ofBorg know what to test.
