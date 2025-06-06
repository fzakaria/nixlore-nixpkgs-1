From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages.smtml: init at 0.7.0
Date: Fri, 06 Jun 2025 06:05:26 +0000
Message-ID: <414281.rc2131565791@nixpkgs.nixlore.dev>
In-Reply-To: <414281.rc2130152405@nixpkgs.nixlore.dev>
References: <414281@nixpkgs.nixlore.dev> <414281.rc2130152405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414281#discussion_r2131565791
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/patricia-tree/default.nix b/pkgs/development/ocaml-modules/patricia-tree/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "codex-semantics-library";
> +    repo = "patricia-tree";
> +    tag = "v${version}";
> +    hash = "sha256-lpmU0KhsyIHxPBiw38ssA7XFEMsRvOT03MByoJG88Xs=";
> +  };
> +
> +  strictDeps = true;
> +

This attribute is already set by `buildDunePackage`, so you don’t have to repeat it explicitly.
