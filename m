From: "f-f" <f-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spago-legacy: 0.21.0 -> 0.21.1, rename from spago
Date: Thu, 02 Oct 2025 11:20:49 +0000
Message-ID: <324944.rc2398400463@nixpkgs.nixlore.dev>
In-Reply-To: <324944.rc2385521637@nixpkgs.nixlore.dev>
References: <324944@nixpkgs.nixlore.dev> <324944.rc2385521637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324944#discussion_r2398400463
X-GitHub-Login: f-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2340,6 +2340,7 @@ mapAliases {
>    soundOfSorting = sound-of-sorting; # Added 2023-07-07
>    SP800-90B_EntropyAssessment = sp800-90b-entropyassessment; # Added on 2024-06-12
>    SPAdes = spades; # Added 2024-06-12
> +  spago = spago-legacy; # Added 2025-09-23

chiming in as the main Spago maintainer - `spago-legacy` is not likely to see any maintenance, so once `spago-next` is stable for some amount of time and we feel like we have migrated the majority of the community then we can properly deprecate it. But yes, as @sternenseemann mentioned usually people that are looking for purescript tooling in nix will use our overlay.
