From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] haskellPackages.selda: unbreak
Date: Tue, 12 Dec 2023 11:02:58 +0000
Message-ID: <273305.rc1423831991@nixpkgs.nixlore.dev>
In-Reply-To: <273305.rc1423331344@nixpkgs.nixlore.dev>
References: <273305@nixpkgs.nixlore.dev> <273305.rc1423331344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273305#discussion_r1423831991
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -265109,7 +265109,6 @@ self: {
>         description = "Multi-backend, high-level EDSL for interacting with SQL databases";
>         license = lib.licenses.mit;
>         hydraPlatforms = lib.platforms.none;

Oops. So I guess you have to run `regenerate-hackage-packages.sh`, not just `regenerate-transitive-broken.sh`
