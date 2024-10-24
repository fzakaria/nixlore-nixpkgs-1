From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.parallel: init at 1.2.4
Date: Thu, 24 Oct 2024 08:13:47 +0000
Message-ID: <350771.rc1814497364@nixpkgs.nixlore.dev>
In-Reply-To: <350771.patch.bab2c4159143@nixpkgs.nixlore.dev>
References: <350771@nixpkgs.nixlore.dev> <350771.patch.bab2c4159143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350771#discussion_r1814497364
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/parallel/default.nix b/pkgs/development/php-packages/parallel/default.nix
> @@ -0,0 +1,22 @@
> +{
> +  buildPecl,
> +  lib,
> +  pkgs,

I forgot this !

Please don't pass `pkgs`, pass `php` instead :)
