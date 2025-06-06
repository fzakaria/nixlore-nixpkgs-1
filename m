From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 06 Jun 2025 00:41:40 +0000
Message-ID: <414281.rc2131127550@nixpkgs.nixlore.dev>
In-Reply-To: <414281.rc2130179634@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.rc2130179634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2131127550
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ocaml-version
> +    qcheck-core
> +    re
> +  ];
> +
> +  checkInputs = [
> +    ppx_inline_test
> +  ];

The package does not build without these? I don't understand.
