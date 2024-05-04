From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of gargoyle libs
Date: Sat, 04 May 2024 11:41:44 +0000
Message-ID: <308934.rc1589970571@nixpkgs.nixlore.dev>
In-Reply-To: <308934.rc1589845790@nixpkgs.nixlore.dev>
References: <308934@nixpkgs.nixlore.dev> <308934.rc1589845790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308934#discussion_r1589970571
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1366,6 +1366,12 @@ self: super: {
>      pkgs.postgresqlTestHook
>    ] super.users-postgresql-simple;
>  
> +  # Need https://github.com/obsidiansystems/gargoyle/pull/45

You can grep for the "relative" parameter to extract the patch for a subfolder.
