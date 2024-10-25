From: "hansemschnokeloch" <hansemschnokeloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.parallel: init at 1.2.4
Date: Fri, 25 Oct 2024 12:07:58 +0000
Message-ID: <350771.rc1816562336@nixpkgs.nixlore.dev>
In-Reply-To: <350771.rc1814497364@nixpkgs.nixlore.dev>
References: <350771@nixpkgs.nixlore.dev> <350771.rc1814497364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350771#discussion_r1816562336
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

As discussed on matrix, extension is now marked as broken if ZTS isn't enabled
