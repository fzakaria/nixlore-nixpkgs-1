From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.reditorsupport.r: unbreak
Date: Fri, 11 Jul 2025 14:12:19 +0000
Message-ID: <424081.rc2200848471@nixpkgs.nixlore.dev>
In-Reply-To: <424081.rc2199779961@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev> <424081.rc2199779961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081#discussion_r2200848471
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4051,6 +4051,22 @@ let
>  
>        reditorsupport.r = callPackage ./reditorsupport.r { };
>  
> +      reditorsupport.r-syntax = buildVscodeMarketplaceExtension {

> That said, it is a bit surprising that the result did not reflect what is currently in the documentation, especially if it had already been read.

To clarify, it had been read *before* the update to it, and there was nothing that indicated to me that a major change to it had been made. If, for example, all the extensions had been moved to their own separate files, that would have flagged that a major change had been made. It doesn't seem like there's an existing PR for that, so I'll add it to my backlog.
