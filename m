From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 10:44:07 +0000
Message-ID: <296009.rc1527150654@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1526782228@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1526782228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527150654
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -309,6 +309,7 @@ in buildFHSEnv rec {
>        description = "Steam dependencies (dummy package, do not use)";
>      };
>  
> +  passthru.steamargs = args;

Yup, only here so I could easily inspect `extraEnv`.

(To be honest, I didn't actually test this yet at all; all I've done is eval this on the mac and do a few remote builds ;) )
