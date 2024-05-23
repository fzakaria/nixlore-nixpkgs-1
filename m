From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] build-support/php: init `buildComposerProject2` and `mkComposerRepository2`
Date: Thu, 23 May 2024 11:15:29 +0000
Message-ID: <308059.rc1611492806@nixpkgs.nixlore.dev>
In-Reply-To: <308059.patch.012319af4650@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev> <308059.patch.012319af4650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059#discussion_r1611492806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
> @@ -4,21 +4,21 @@
>    php,
>  }:
>  
> -php.buildComposerProject (finalAttrs: {
> +php.buildComposerProject2 (finalAttrs: {
>    pname = "psalm";
> -  version = "5.22.2";
> +  version = "5.24.0";

The commit should contain this update, too
