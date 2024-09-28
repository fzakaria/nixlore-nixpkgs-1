From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 28 Sep 2024 23:28:43 +0000
Message-ID: <318727.rc1779817322@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1685354139@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1685354139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1779817322
X-GitHub-Login: melvyn2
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

As I mentioned below, I think this feature belongs in a separate PR, else this one might never land.
