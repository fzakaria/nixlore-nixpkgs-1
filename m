From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: update stackage and hackage
Date: Mon, 18 Mar 2024 11:00:05 +0000
Message-ID: <296524.c2003606801@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524#issuecomment-2003606801
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small question: In the current nixos-unstable, `haskell.packages.ghc98.ghcide` is not buildable. In general would it be possible to have a prebuilt `haskell-language-server` for the GHC versions it supports? Building the whole dependency tree of it on my laptop takes forever. Especially annoying just to see that one of the later packages (ghcide in this case) is broken
