From: "hansemschnokeloch" <hansemschnokeloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.parallel: init at 1.2.4
Date: Thu, 24 Oct 2024 08:16:59 +0000
Message-ID: <350771.rc1814502422@nixpkgs.nixlore.dev>
In-Reply-To: <350771.rc1814497364@nixpkgs.nixlore.dev>
References: <350771@nixpkgs.nixlore.dev> <350771.rc1814497364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350771#discussion_r1814502422
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/parallel/default.nix b/pkgs/development/php-packages/parallel/default.nix
> @@ -0,0 +1,22 @@
> +{
> +  buildPecl,
> +  lib,
> +  pkgs,

I've an infinite recursion if I pass php instead of pkgs.
