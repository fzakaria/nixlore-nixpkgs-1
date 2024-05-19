From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Sun, 19 May 2024 06:15:41 +0000
Message-ID: <293417.rc1605956063@nixpkgs.nixlore.dev>
In-Reply-To: <293417.rc1605805893@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev> <293417.rc1605805893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#discussion_r1605956063
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldc/generic.nix b/pkgs/by-name/ld/ldc/generic.nix
> @@ -14,52 +30,46 @@ let
> [...]
> +    inherit hash;
> +    fetchSubmodules = true;
>    };
>  
>    # https://issues.dlang.org/show_bug.cgi?id=19553
>    hardeningDisable = [ "fortify" ];
>  
>    postUnpack = ''

Done, thanks
