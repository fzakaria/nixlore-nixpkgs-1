From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.earcut: init at 1.1.5
Date: Thu, 19 Sep 2024 21:14:34 +0000
Message-ID: <343101.rc1767604017@nixpkgs.nixlore.dev>
In-Reply-To: <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
References: <343101@nixpkgs.nixlore.dev> <343101.patch.4096bedc1098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343101#discussion_r1767604017
X-GitHub-Login: dotlambda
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

Use GitHub or similar
