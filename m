From: "JeanCASPAR" <JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.tecosaur.latex-utilities: init at 0.4.14
Date: Sat, 19 Apr 2025 14:09:26 +0000
Message-ID: <399845.rc2051490730@nixpkgs.nixlore.dev>
In-Reply-To: <399845.rc2051418320@nixpkgs.nixlore.dev>
References: <399845@nixpkgs.nixlore.dev> <399845.rc2051418320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399845#discussion_r2051490730
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix b/pkgs/applications/editors/vscode/extensions/tecosaur.latex-utilities/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  vscode-utils,
> +  jq,
> +  moreutils,
> +  texlivePackages,
> +}:
> +
> +vscode-utils.buildVscodeMarketplaceExtension rec {

Ok, I have ve done so.
