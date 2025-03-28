From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 28 Mar 2025 14:56:26 +0000
Message-ID: <389585.rc2018837624@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc2013339895@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc2013339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2018837624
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

Let's merge this today, and maybe try to reimplement the extensions structure to use a versions.json later. @emaryn you okay with that?
