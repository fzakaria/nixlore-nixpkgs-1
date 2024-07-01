From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Mon, 01 Jul 2024 19:33:39 +0000
Message-ID: <283317.rc1661463233@nixpkgs.nixlore.dev>
In-Reply-To: <283317.rc1660412773@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.rc1660412773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1661463233
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +      perl Makefile.PL PREFIX=$out INSTALLDIRS=site
> +    '';
> +    # Test do not work -- wrong include path
> +    doCheck = false;
> +  };
> +
> +  # it contains compiled versions of certain key subroutines used in VEP
> +  ensembl = ensemblGit "ensembl" "sha256-labyyqp+FRLIN9y4koePkX5fUls8HbCJlgYHUA0JR/0=";

That's weird. I've updated it but not sure why it changed (maybe github ?).
