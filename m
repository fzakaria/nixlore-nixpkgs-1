From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mpd: remove `with lib;`
Date: Thu, 05 Sep 2024 17:47:18 +0000
Message-ID: <339100.rc1745941617@nixpkgs.nixlore.dev>
In-Reply-To: <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
References: <339100@nixpkgs.nixlore.dev> <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339100#discussion_r1745941617
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -106,43 +103,43 @@ in {
> [...]
> +          type = lib.types.str;
>            default = "127.0.0.1";
> -          example = "any";
> +          example = "lib.any";
>            description = ''
>              The address for the daemon to listen on.
> -            Use `any` to listen on all addresses.
> +            Use `lib.any` to listen on all addresses.

revert
