From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update liquidsoap and its dependencies
Date: Wed, 08 May 2024 16:51:32 +0000
Message-ID: <310112.rc1594333697@nixpkgs.nixlore.dev>
In-Reply-To: <310112.patch.19fead777ddd@nixpkgs.nixlore.dev>
References: <310112@nixpkgs.nixlore.dev> <310112.patch.19fead777ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310112#discussion_r1594333697
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -566,7 +566,8 @@ let
>  
>      gapi-ocaml = callPackage ../development/ocaml-modules/gapi-ocaml { };
>  
> -    gd4o = callPackage ../development/ocaml-modules/gd4o { };

We should remove the files as well, are there any other packages that use this package?
