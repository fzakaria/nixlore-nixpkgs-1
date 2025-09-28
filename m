From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spago-legacy: 0.21.0 -> 0.21.1, rename from spago
Date: Sun, 28 Sep 2025 15:13:29 +0000
Message-ID: <324944.rc2386081421@nixpkgs.nixlore.dev>
In-Reply-To: <324944.rc2385521637@nixpkgs.nixlore.dev>
References: <324944@nixpkgs.nixlore.dev> <324944.rc2385521637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324944#discussion_r2386081421
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2340,6 +2340,7 @@ mapAliases {
>    soundOfSorting = sound-of-sorting; # Added 2023-07-07
>    SP800-90B_EntropyAssessment = sp800-90b-entropyassessment; # Added on 2024-06-12
>    SPAdes = spades; # Added 2024-06-12
> +  spago = spago-legacy; # Added 2025-09-23

It really depends. Ideally, we'd just package [“spago@next”](https://github.com/purescript/spago) at `pkgs.spago` which would upgrade it seamlessly for existing users. I do not know when/if this is going to happen. I will not invest time into this as I don't use PureScript. My impression is that purescript doesn't receive a lot of attention in Nixpkgs lately, but I may be wrong.

Upstream PureScript devs seem to have little interest in having their work packaged by Nixpkgs and provide an overlay instead.
