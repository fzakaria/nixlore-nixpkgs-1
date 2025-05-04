From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lcov-cobertura: add missing build dependency setuptools_scm, fix build
Date: Sun, 04 May 2025 23:31:36 +0000
Message-ID: <403700.rc2072741082@nixpkgs.nixlore.dev>
In-Reply-To: <403700.rc2072576416@nixpkgs.nixlore.dev>
References: <403700@nixpkgs.nixlore.dev> <403700.rc2072576416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403700#discussion_r2072741082
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
> @@ -19,7 +20,15 @@ buildPythonPackage rec {
>      hash = "sha256-76jiZPK93rt/UCTkrOErYz2dWQSLxkdCfR4blojItY8=";
>    };
>  
> -  build-system = [ setuptools ];
> +  postPatch = ''

done!
