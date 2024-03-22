From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensta: Add new package
Date: Fri, 22 Mar 2024 22:06:29 +0000
Message-ID: <298013.rc1536268045@nixpkgs.nixlore.dev>
In-Reply-To: <298013.rc1536265824@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev> <298013.rc1536265824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013#discussion_r1536268045
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/opensta/default.nix b/pkgs/applications/science/electronics/opensta/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      homepage = "https://davidkebo.com/cudd/";
> +      license = licenses.bsd3;
> +    };
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "opensta";
> +  # project doesn't seem to make formal releases, this is the date of last commit
> +  version = "20240321";

Yes, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
