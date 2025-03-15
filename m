From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tp-auto-kbbl: enable upower service
Date: Sat, 15 Mar 2025 12:32:04 +0000
Message-ID: <388006.rc1996815742@nixpkgs.nixlore.dev>
In-Reply-To: <388006.rc1993473083@nixpkgs.nixlore.dev>
References: <388006@nixpkgs.nixlore.dev> <388006.rc1993473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388006#discussion_r1996815742
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tp-auto-kbbl.nix b/nixos/modules/services/misc/tp-auto-kbbl.nix
> @@ -37,6 +37,8 @@ in
>    config = lib.mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
>  
> +    services.upower.enable = true;

> On one hand I don't think tp-auto-kbbl cannot work without upower

Ahh if it can't work then its probably best to just leave it as what you have.
