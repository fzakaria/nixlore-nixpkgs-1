From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Sun, 26 May 2024 15:23:05 +0000
Message-ID: <314775.rc1615223989@nixpkgs.nixlore.dev>
In-Reply-To: <314775.patch.a7441feb23f2@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.patch.a7441feb23f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1615223989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
> @@ -13,13 +13,13 @@
>  
>  buildDotnetModule rec {
>    pname = "jellyfin";
> -  version = "10.9.1"; # ensure that jellyfin-web has matching version
> +  version = "10.9.2"; # ensure that jellyfin-web has matching version

BTW you can add a `lib.warn` that will disturb ofborg's evaluation by comparing the versions.
