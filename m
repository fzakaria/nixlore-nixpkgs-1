From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [haskell-updates] haskellPackages: Stackage LTS 23.5 -> 23.8
Date: Sun, 09 Feb 2025 20:27:12 +0000
Message-ID: <380707.c2646571999@nixpkgs.nixlore.dev>
In-Reply-To: <380707@nixpkgs.nixlore.dev>
References: <380707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380707#issuecomment-2646571999
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied #380422 on top of this, dropping the fixup.

Making the following changes, I can build postgrest (both dynamic and static :rocket:):
- Drop override for `psqueues` in `configuration-common.nix`
- Drop override for `deferred-folds` in `configuration-common.nix`
- Keep `doJailbreak super.text-builder` from my fixup (the hackage release after my PR didn't happen because of a CI failure)

I can test more packages, seeing which parts in configuration-common can/need to be dropped now. How would you prefer to have the feedback on that?
