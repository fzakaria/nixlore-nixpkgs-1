From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Thu, 06 Jun 2024 00:57:36 +0000
Message-ID: <293417.rc1628601997@nixpkgs.nixlore.dev>
In-Reply-To: <293417.patch.b8eef4c70d1c@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev> <293417.patch.b8eef4c70d1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#discussion_r1628601997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldc/package.nix b/pkgs/by-name/ld/ldc/package.nix
> @@ -14,52 +29,44 @@ let
> [...]
>    };
>  
>    # https://issues.dlang.org/show_bug.cgi?id=19553
>    hardeningDisable = [ "fortify" ];
>  
> -  postUnpack = ''
> +  postPatch = ''
>      patchShebangs .

We can't limit that to some directories only?
