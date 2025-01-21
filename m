From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 09:54:11 +0000
Message-ID: <374977.rc1923403038@nixpkgs.nixlore.dev>
In-Reply-To: <374977.patch.527405539523@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.patch.527405539523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1923403038
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -34,13 +34,13 @@
> [...]
>    pname = "psycopg";
> -  version = "3.2.3";
> +  version = "3.2.4";
>  
>    src = fetchFromGitHub {
>      owner = "psycopg";
> -    repo = pname;
> +    repo = "psycopg";

as other said, not sure this is needed.
