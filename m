From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.php-spx: change pname to spx
Date: Tue, 05 Dec 2023 16:42:47 +0000
Message-ID: <268098.rc1415957751@nixpkgs.nixlore.dev>
In-Reply-To: <268098.rc1415929629@nixpkgs.nixlore.dev>
References: <268098@nixpkgs.nixlore.dev> <268098.rc1415929629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268098#discussion_r1415957751
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -312,7 +312,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>      phalcon = callPackage ../development/php-packages/phalcon { };
>  
> -    php-spx = callPackage ../development/php-packages/php-spx { };
> +    php-spx = lib.warn "php-spx is deprecated, use spx instead" self.extensions.spx;

Thanks @jtojnar!
