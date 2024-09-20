From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Fri, 20 Sep 2024 15:14:13 +0000
Message-ID: <343101.rc1768800660@nixpkgs.nixlore.dev>
In-Reply-To: <343101.rc1767604017@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.rc1767604017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1768800660
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/earcut/default.nix b/pkgs/development/python-modules/earcut/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    numpy
> +  ];
> +
> +  pythonImportsCheck = [ "earcut" ];
> +
> +  meta = with lib; {
> +    description = "A pure Python port of the earcut JS triangulation library";
> +    homepage = "https://pypi.org/project/earcut/";

WIP
