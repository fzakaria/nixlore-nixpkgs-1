From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Tue, 02 Jul 2024 00:05:14 +0000
Message-ID: <283317.rc1661650956@nixpkgs.nixlore.dev>
In-Reply-To: <283317.rc1660412333@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.rc1660412333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1661650956
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +}:
> +
> +let
> +  version = "110";
> +  customInstallPhase = ''
> +    mkdir -p $out/${perl.libPrefix}/${perl.version}/
> +    tests=$(find modules/ -mindepth 1 -maxdepth 1 -type d | grep -v t)
> +    cp -r $tests $out/${perl.libPrefix}/${perl.version}/

:point_up:
