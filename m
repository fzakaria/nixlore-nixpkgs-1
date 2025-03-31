From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Mon, 31 Mar 2025 21:57:13 +0000
Message-ID: <393135.rc2021831372@nixpkgs.nixlore.dev>
In-Reply-To: <393135.rc2021692260@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev> <393135.rc2021692260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#discussion_r2021831372
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdbtools/default.nix b/pkgs/development/python-modules/rdbtools/default.nix
> @@ -15,13 +17,21 @@ buildPythonApplication rec {
> [...]
> -    python-lzf
>    ];
>  
> -  # No tests in published package
> -  doCheck = false;
> +  pythonImportsCheck = [ "rdbtools" ];
>  
>    meta = with lib; {

Done
