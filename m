From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-cobol: 3.1.2 -> 3.2, rename, reformat, add NIST tests
Date: Sun, 07 Jul 2024 20:45:11 +0000
Message-ID: <325294.rc1667761601@nixpkgs.nixlore.dev>
In-Reply-To: <325294.rc1667752905@nixpkgs.nixlore.dev>
References: <325294@nixpkgs.nixlore.dev> <325294.rc1667752905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325294#discussion_r1667761601
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    # Don't unpack the file. GnuCOBOL's `make test` will take care of it
> +    dontUnpack = true;
> +    installPhase = ''
> +      mkdir $out
> +      cp -v $src $out/newcob.val.tar.gz
> +    '';
> +  };

Ah, yes, that suffices! Thanks for the suggestions :heart:
