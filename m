From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.reditorsupport.r: unbreak
Date: Fri, 11 Jul 2025 14:18:17 +0000
Message-ID: <424081.rc2200860079@nixpkgs.nixlore.dev>
In-Reply-To: <424081.rc2199779961@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev> <424081.rc2199779961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081#discussion_r2200860079
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4051,6 +4051,22 @@ let
>  
>        reditorsupport.r = callPackage ./reditorsupport.r { };
>  
> +      reditorsupport.r-syntax = buildVscodeMarketplaceExtension {

Fair enough. Let's move on.
