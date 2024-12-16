From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Mon, 16 Dec 2024 20:24:57 +0000
Message-ID: <329928.rc1887543596@nixpkgs.nixlore.dev>
In-Reply-To: <329928.rc1870711249@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.rc1870711249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r1887543596
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplification/default.nix b/pkgs/development/python-modules/simplification/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "urschrei";
> +    repo = "simplification";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DgPzcpg6x7kkNfOGypbdVys5iYMyLlf+SjOE1Mr7A+A=";
> +  };
> +
> +  prePatch = ''
> +    cp ${rdp}/{include/header.h,lib/librdp.so} src/simplification

can you give details about this? I cannot reproducible
