From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keymapp: Migrate to pkg/by-name, nixfmt-rfc-style and update 1.1.1 -> 1.2.1
Date: Tue, 25 Jun 2024 20:03:19 +0000
Message-ID: <320606.rc1653490266@nixpkgs.nixlore.dev>
In-Reply-To: <320606.patch.4d5f87ef1fc8@nixpkgs.nixlore.dev>
References: <320606@nixpkgs.nixlore.dev> <320606.patch.4d5f87ef1fc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320606#discussion_r1653490266
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9495,8 +9495,6 @@ with pkgs;
>  
>    keyfuzz = callPackage ../tools/inputmethods/keyfuzz { };
>  
> -  keymapp = callPackage ../applications/misc/keymapp { };
> -

Is this expected? I thought you need this entry in order to reference the package by `nixkpgs#keymapp`.
