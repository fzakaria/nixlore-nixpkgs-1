From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Tue, 26 Mar 2024 22:25:33 +0000
Message-ID: <283317.rc1540186165@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1540186165
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    cp -r $tests $out/${perl.libPrefix}/${perl.version}/
> +  '';
> +
> +  ensemblGit = n: r: s:
> +    # Copy modules directly
> +    stdenv.mkDerivation rec {
> +      name = n;
> +      version = "110";

If using an unreleased commit, the version should be `0-unstable-YYYY-MM-DD` (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
