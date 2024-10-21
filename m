From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycrdt: 0.10.3 -> 0.10.4
Date: Mon, 21 Oct 2024 14:49:21 +0000
Message-ID: <350215.rc1808976527@nixpkgs.nixlore.dev>
In-Reply-To: <350215.rc1808912169@nixpkgs.nixlore.dev>
References: <350215@nixpkgs.nixlore.dev> <350215.rc1808912169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350215#discussion_r1808976527
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycrdt/default.nix b/pkgs/development/python-modules/pycrdt/default.nix
> @@ -23,14 +23,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "jupyter-server";
>      repo = "pycrdt";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-Z7u0ix9IjXaq0OKgH3Yvt5cAmAYSCyHT/ZcPLANuVzU=";
> +    hash = "sha256-nKjXEXvEIGtwbSoabz7UBsx4nfsCgUXm+JdSL5Z/b38=";
> +    rev = "refs/tags/${version}";

It's a mistake. Fixed.
