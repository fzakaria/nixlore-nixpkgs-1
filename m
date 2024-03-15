From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Fri, 15 Mar 2024 20:05:50 +0000
Message-ID: <296009.rc1526782228@nixpkgs.nixlore.dev>
In-Reply-To: <296009.patch.c67a030aa25b@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.patch.c67a030aa25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1526782228
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -309,6 +309,7 @@ in buildFHSEnv rec {
>        description = "Steam dependencies (dummy package, do not use)";
>      };
>  
> +  passthru.steamargs = args;

that is unrelated to the actual update, isnt it?  (just to understand where it might be used for)
