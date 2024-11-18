From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 14:40:23 +0000
Message-ID: <355053.rc1846703927@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836951039@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836951039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1846703927
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -18,13 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = if berryVersion == 4 then hash_4 else hash_3;
>    };
>  
> -  buildInputs = [
> -    nodejs
> -  ];
> +  buildInputs = [ nodejs ];

done
