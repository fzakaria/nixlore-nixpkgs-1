From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Tue, 17 Jun 2025 13:48:00 +0000
Message-ID: <391520.rc2152329610@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.524d5d8df04d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.524d5d8df04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2152329610
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
> @@ -507,6 +510,7 @@ let
>            curl = "${curl}/bin/curl";
>            nix-prefetch-git = "${nix-prefetch-git}/bin/nix-prefetch-git";
>            printf = "${coreutils}/bin/printf";
> +          tree-sitter = "${lib.getExe tree-sitter}";

no need for the quotes
