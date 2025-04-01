From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Tue, 01 Apr 2025 21:11:32 +0000
Message-ID: <383897.rc2023683425@nixpkgs.nixlore.dev>
In-Reply-To: <383897.rc2018558222@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.rc2018558222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r2023683425
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/haven.nix b/nixos/modules/services/web-apps/haven.nix
> @@ -0,0 +1,246 @@
> +{
> +  config,
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +let
> +  defaultConfig = {

Thanks for the hint! That might have worked, too. 

I discovered that [builtins.fromTOML](https://nix.dev/manual/nix/2.26/language/builtins.html#builtins-fromTOML) can parse the file so I went with Option 1 now.
