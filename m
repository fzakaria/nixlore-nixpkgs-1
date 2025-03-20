From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 20 Mar 2025 16:03:22 +0000
Message-ID: <391520.rc2005980592@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2005980592
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -58,4 +65,9 @@ stdenv.mkDerivation ({
>      fi
>      runHook postInstall
>    '';
> +
> +  meta = {
> +    broken = isBroken;

Might as well rename it to `broken` and `inherit` it here IMO.
