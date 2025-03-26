From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Wed, 26 Mar 2025 07:54:20 +0000
Message-ID: <389585.rc2013566317@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc2013339895@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc2013339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2013566317
X-GitHub-Login: JohnRTitor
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

To be honest, I am in favor of updating all of them in one go, periodically, while still allowing updates of individual extensions. vscode-extensions maintenance is the second worst on Nixpkgs, after kernel modules. 

Provided we account for bugs like these of course. (https://github.com/NixOS/nixpkgs/pull/392786)
