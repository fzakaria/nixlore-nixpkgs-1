From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tp-auto-kbbl: enable upower service
Date: Sun, 16 Mar 2025 11:02:11 +0000
Message-ID: <388006.rc1997559906@nixpkgs.nixlore.dev>
In-Reply-To: <388006.rc1993473083@nixpkgs.nixlore.dev>
References: <388006@nixpkgs.nixlore.dev> <388006.rc1993473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388006#discussion_r1997559906
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tp-auto-kbbl.nix b/nixos/modules/services/misc/tp-auto-kbbl.nix
> @@ -37,6 +37,8 @@ in
>    config = lib.mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
>  
> +    services.upower.enable = true;

Okay, then I'll leave it that way for now. Thank you!
