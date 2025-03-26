From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Wed, 26 Mar 2025 07:42:55 +0000
Message-ID: <389585.rc2013549787@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc2013339895@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc2013339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2013549787
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix
> @@ -8,13 +8,7 @@
> [...]
> -  coreutils,
> -  gnused,
> -  jq,
> -  nix,
> +  vscode-extensions-update-script,
>  }:
>  
>  vscode-utils.buildVscodeMarketplaceExtension rec {

If I were to vote, I'd vote for updating them individually, without using any kind of json file.
