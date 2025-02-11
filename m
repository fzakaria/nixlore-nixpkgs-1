From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] charmcraft: 3.2.2 -> 3.4.2
Date: Tue, 11 Feb 2025 20:18:57 +0000
Message-ID: <381233.rc1951537475@nixpkgs.nixlore.dev>
In-Reply-To: <381233.patch.aac0d171adb6@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev> <381233.patch.aac0d171adb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233#discussion_r1951537475
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-application/default.nix b/pkgs/development/python-modules/craft-application/default.nix
> @@ -39,12 +39,12 @@ buildPythonPackage rec {
> [...]
> -    hash = "sha256-rKeEi9z5eQfjn0Q4FR6CVIz9YDS7Ejg4cqcor5wtz0s=";
> +    hash = "sha256-DprItAuGjw8AACeJDrIa6KIWLSyImuWI0qeROpPohtM=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace-fail "setuptools==75.2.0" "setuptools"
> +      --replace-fail "setuptools==75.8.0" "setuptools"

Can't we use `pythonRelaxDeps` ? (I have the feeling I already asked this question, am I crazy or... ? :D )
