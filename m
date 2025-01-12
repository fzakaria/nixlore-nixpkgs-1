From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.jsonconversion: relax numpy
Date: Sun, 12 Jan 2025 15:07:14 +0000
Message-ID: <373057.rc1912472336@nixpkgs.nixlore.dev>
In-Reply-To: <373057.patch.66de21965a6c@nixpkgs.nixlore.dev>
References: <373057@nixpkgs.nixlore.dev> <373057.patch.66de21965a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373057#discussion_r1912472336
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
> @@ -13,22 +15,25 @@ buildPythonPackage rec {
> [...]
>  
>    pythonRemoveDeps = [
> +    "numpy"
>      "pytest-runner"
>      "pytest"
>    ];
>  
> +  pythonRelaxDeps = [ "numpy" ];

We shall only need one of these?
