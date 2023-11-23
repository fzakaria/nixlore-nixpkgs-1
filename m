From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graphene-hardened-malloc: migrate to by-name, build light variant
Date: Thu, 23 Nov 2023 13:10:51 +0000
Message-ID: <266540.rc1403371222@nixpkgs.nixlore.dev>
In-Reply-To: <266540.rc1403154225@nixpkgs.nixlore.dev>
References: <266540@nixpkgs.nixlore.dev> <266540.rc1403154225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266540#discussion_r1403371222
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
> @@ -10,7 +10,15 @@ let
> [...]
>        description = ''
>          An allocator designed to mitigate memory corruption attacks, such as
> -        those caused by use-after-free bugs.
> +        those caused by use-after-free bugs - Default variant.
> +      '';
> +    };
> +
> +    graphene-hardened-light = {

I'll try to rewrite both of these then
