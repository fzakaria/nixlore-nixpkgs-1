From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 16 Aug 2024 14:06:17 +0000
Message-ID: <318727.rc1719893900@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1685354139@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1685354139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1719893900
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -138,22 +245,52 @@ in
>    ###### Implementation
>  
>    config = mkIf cfg.enable {
> +    services.mysql = {
> +      enable = true;

Hmm, that's a way to see it. I don't have a strong opinion, but this should be mentioned in the release notes (users will now have a mysql DB to backup).
