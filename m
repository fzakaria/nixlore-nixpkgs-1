From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: enable on unix platforms
Date: Tue, 03 Sep 2024 15:49:01 +0000
Message-ID: <339149.rc1742301489@nixpkgs.nixlore.dev>
In-Reply-To: <339149.rc1741504925@nixpkgs.nixlore.dev>
References: <339149@nixpkgs.nixlore.dev> <339149.rc1741504925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339149#discussion_r1742301489
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -61,7 +61,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/rossmacarthur/sheldon";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ seqizz ];
> -    platforms = platforms.linux;

There's no reason to artificially restrict the platforms, IMO it should stay unset and use the defaults from the rust builder.
