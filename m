From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/movim: fixups
Date: Mon, 16 Dec 2024 20:14:10 +0000
Message-ID: <364229.rc1887531366@nixpkgs.nixlore.dev>
In-Reply-To: <364229.patch.180c953138c3@nixpkgs.nixlore.dev>
References: <364229@nixpkgs.nixlore.dev> <364229.patch.180c953138c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364229#discussion_r1887531366
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -60,16 +60,16 @@ let
>        let
>          appDir = "$out/share/php/${finalAttrs.pname}";
>  
> -        stateDirectories = ''
> +        stateDirectories = /* sh */ ''

is this a new convention in nixpkgs, or a style you decided to use?
