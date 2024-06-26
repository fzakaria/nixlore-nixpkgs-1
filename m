From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Wed, 26 Jun 2024 10:36:16 +0000
Message-ID: <320783.rc1654568152@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653095635@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653095635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1654568152
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    tree_sitter_org_nvim = "tree_sitter_org";
> +  };
> +  langIdent = langIdentOverrides.${snakeCaseName} or snakeCaseName;
> +in
> +assert (lib.assertMsg (!(grammarDrv.meta ? license)) ''
> +  As of this writing, ${grammarDrv.pname} surprisingly doesn't have a license.
> +  This trap is set here to guarantee that if it ever does have a license, this package will inherit the license.
> +'');

This statement, on a technical level, doesn't make sense, so I think it's nonsensical.
