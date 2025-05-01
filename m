From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Thu, 01 May 2025 11:06:11 +0000
Message-ID: <323231.rc2070158021@nixpkgs.nixlore.dev>
In-Reply-To: <323231.rc2062566228@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.rc2062566228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r2070158021
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,585 @@
> [...]
> +      dangerous_allow_public_without_auth = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Learn more at https://docs.stashapp.cc/networking/authentication-required-when-accessing-stash-from-the-internet/";
> +      };
> +      gallery_cover_regex = mkOption {
> +        type = types.str;
> +        default = "(poster|cover|folder|board)\.[^\.]+$";

Fix in #403279
