From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Wed, 29 Nov 2023 23:20:06 +0000
Message-ID: <270558.rc1409981707@nixpkgs.nixlore.dev>
In-Reply-To: <270558.rc1408699837@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev> <270558.rc1408699837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#discussion_r1409981707
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -215,11 +215,8 @@ mapAliases ({
>    elixir_ls = elixir-ls; # Added 2023-03-20
>  
>    # Emacs
> -  emacs28NativeComp = emacs28; # Added 2022-06-08
> -  emacs28Packages = emacs28.pkgs; # Added 2021-10-04
> -  emacs28WithPackages = emacs28.pkgs.withPackages; # Added 2021-10-04

They are here just because we were maintaining two versions at the same time.

There is no need to bump them.
