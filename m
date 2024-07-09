From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.optax: 0.2.2 -> 0.2.3
Date: Tue, 09 Jul 2024 21:41:31 +0000
Message-ID: <325867.rc1671273479@nixpkgs.nixlore.dev>
In-Reply-To: <325867.patch.091f91d06153@nixpkgs.nixlore.dev>
References: <325867@nixpkgs.nixlore.dev> <325867.patch.091f91d06153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325867#discussion_r1671273479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
> @@ -22,23 +30,26 @@ buildPythonPackage rec {
> [...]
>      "testsout"
>    ];
>  
> -  nativeBuildInputs = [ flit-core ];
> +  build-system = [ flit-core ];
>  
> -  buildInputs = [ jaxlib ];
> +  # buildInputs = [ jaxlib ];

What's up with this line?
