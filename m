From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.2.1 -> 1.2.2, add missing runtime dependency, remove obsolete substitution, add maintainer
Date: Mon, 14 Jul 2025 12:52:09 +0000
Message-ID: <387986.rc2204870474@nixpkgs.nixlore.dev>
In-Reply-To: <387986.rc2203435433@nixpkgs.nixlore.dev>
References: <387986@nixpkgs.nixlore.dev> <387986.rc2203435433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387986#discussion_r2204870474
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad/default.nix b/pkgs/development/python-modules/datalad/default.nix
> @@ -73,6 +73,10 @@ buildPythonPackage rec {
>      git
>    ];
>  
> +  propagatedBuildInputs = [
> +    git-annex
> +  ];
> +

Lets see how https://github.com/NixOS/nixpkgs/pull/387986/commits/76ff4be405e2ab070ad6fcb7ea787dcd7f39177d works
