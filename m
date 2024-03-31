From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.fused-effects: jailbreak + unbreak dependents
Date: Sun, 31 Mar 2024 08:27:03 +0000
Message-ID: <297228.c2028599699@nixpkgs.nixlore.dev>
In-Reply-To: <297228@nixpkgs.nixlore.dev>
References: <297228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297228#issuecomment-2028599699
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Philosophically" I agree that fixes should go to master directly, but pragmatically this tends to create conflicts as most of the development happens on `haskell-updates` (in fact there's a merge conflict right now caused by this PR, but I'm about to push a resolution).
