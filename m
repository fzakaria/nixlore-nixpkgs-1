From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscodeExtension: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sun, 16 Mar 2025 21:01:32 +0000
Message-ID: <390180.rc1997708456@nixpkgs.nixlore.dev>
In-Reply-To: <390180.patch.7e022a68d457@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev> <390180.patch.7e022a68d457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180#discussion_r1997708456
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -57,21 +56,21 @@ let
>          # If other directories are present but `sourceRoot` is unset, the unpacker phase fails.
>          sourceRoot = "extension";
>  
> +        # Todo: should we keep this here? It is only used in the installPhase.

I'd be fine dropping it.
