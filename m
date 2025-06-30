From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix `regenerate-hackage-packages`
Date: Mon, 30 Jun 2025 06:30:57 +0000
Message-ID: <421127.c3017960504@nixpkgs.nixlore.dev>
In-Reply-To: <421127@nixpkgs.nixlore.dev>
References: <421127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421127#issuecomment-3017960504
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides that I am slightly confused because we already had a cabal2nix-unstable bump quite recently. Wondering where that is and whether that will create a merge conflict or something at some point.

That was in #416056, which apparently targeted `staging`. So the answer is yes. Should we cherry-pick that PR into haskell-updates instead or so?
