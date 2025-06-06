From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 06 Jun 2025 06:08:21 +0000
Message-ID: <414281.rc2131568508@nixpkgs.nixlore.dev>
In-Reply-To: <414281.rc2130170300@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.rc2130170300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2131568508
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    hash = "sha256-lpmU0KhsyIHxPBiw38ssA7XFEMsRvOT03MByoJG88Xs=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    mdx
> +  ];

Sorry, there was a typo in my previous comment. The differences are twofold: `mdx` is a check-input (so not kept as a dependency in case you set `doCheck` to false); and only the binary is needed on the “native” platform.
