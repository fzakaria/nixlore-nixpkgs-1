From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Sun, 30 Mar 2025 17:20:04 +0000
Message-ID: <394651.rc2020204617@nixpkgs.nixlore.dev>
In-Reply-To: <394651.patch.669838a73e22@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.patch.669838a73e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020204617
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  tree-sitter,
> +  tree-sitter-c-sharp,
> +  tree-sitter-embedded-template,
> +  tree-sitter-yaml,
> +}:
> +
> +let
> +  pname = "tree_sitter_language_pack";

Probably not a good idea to name this variable `pname` when it is, in fact, not the pname for this.
