From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Thu, 05 Jun 2025 20:13:44 +0000
Message-ID: <414281.rc2130179634@nixpkgs.nixlore.dev>
In-Reply-To: <414281.patch.7534a8ad2cc5@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.patch.7534a8ad2cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2130179634
X-GitHub-Login: vbgl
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

```suggestion
  checkInputs = [
    mdx
    ppx_inline_test
    qcheck-core
  ];
```
