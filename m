From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Release 23.05] jellyfin & jellyfin-web: update to 10.8.13
Date: Thu, 30 Nov 2023 01:08:41 +0000
Message-ID: <270998.rc1410041430@nixpkgs.nixlore.dev>
In-Reply-To: <270998.rc1410037103@nixpkgs.nixlore.dev>
References: <270998@nixpkgs.nixlore.dev> <270998.rc1410037103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270998#discussion_r1410041430
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -29,7 +29,7 @@ buildNpmPackage rec {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script {};
> +  passthru.updateScript = nix-update-script { };

Looks like the bot can do the backport: #271075
