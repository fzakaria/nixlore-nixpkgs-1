From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-23.11] steam: add extraCompatPackages
Date: Sun, 17 Mar 2024 21:06:15 +0000
Message-ID: <296724.rc1527614566@nixpkgs.nixlore.dev>
In-Reply-To: <296724@nixpkgs.nixlore.dev>
References: <296724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296724#discussion_r1527614566
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -291,6 +291,7 @@ in buildFHSEnv rec {
>        description = "Steam dependencies (dummy package, do not use)";
>      };
>  
> +  passthru.steamargs = args;

This change is not compatible. Either annotate the args up to with `@args` just drop it; it's unrelated.
