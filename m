From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Mon, 27 May 2024 06:05:09 +0000
Message-ID: <314775.rc1615514570@nixpkgs.nixlore.dev>
In-Reply-To: <314775.patch.30dac56dab94@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.patch.30dac56dab94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1615514570
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -1,41 +1,44 @@
> [...]
>  in
>  buildNpmPackage' rec {
>    pname = "jellyfin-web";
> -  version = "10.9.2";
> +  version = "10.9.3";
>  
> -  src = fetchFromGitHub {
> +  # nixpkgs-update: no auto update

Why is that? I'm not sure that if `nixpkgs-update` will try to update it, it will fail. I think though, that it won't update a PR, because it won't understand that it should also update `jellyfin`, so that evaluation will be fixed.
