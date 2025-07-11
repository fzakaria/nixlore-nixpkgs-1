From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.reditorsupport.r: unbreak
Date: Fri, 11 Jul 2025 14:08:53 +0000
Message-ID: <424081.rc2200841713@nixpkgs.nixlore.dev>
In-Reply-To: <424081.rc2199779961@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev> <424081.rc2199779961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081#discussion_r2200841713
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

Just to clarify: the conventions you're referring to were updated about a month ago (https://github.com/NixOS/nixpkgs/pull/417117), and the goal is to gradually align new submissions with these updated guidelines. While it is true that many existing derivations do not yet follow them, the intent is to improve consistency going forward, not to reproduce the current inconsistencies.

So yes, I do recommend following the documented approach, not because it has always been done that way, but because it’s how it *should* be done now.

Regarding the wording of my original comment, point taken. I’ll be more mindful of how I phrase things in the future. That said, it is a bit surprising that the result did not reflect what is currently in the documentation, especially if it had already been read. Let’s aim to keep things aligned moving forward.
