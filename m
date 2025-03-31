From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Mon, 31 Mar 2025 03:34:52 +0000
Message-ID: <394651.rc2020375621@nixpkgs.nixlore.dev>
In-Reply-To: <394651.rc2020204617@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.rc2020204617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020375621
X-GitHub-Login: yzx9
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

Reasonable suggestion, I have remove it.
