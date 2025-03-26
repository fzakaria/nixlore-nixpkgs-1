From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Wed, 26 Mar 2025 06:22:17 +0000
Message-ID: <389585.rc2013465430@nixpkgs.nixlore.dev>
In-Reply-To: <389585.rc2013339895@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.rc2013339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2013465430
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

Sorry, I meant that we should be able to override passthru.updateScript in extensions when we want.

https://github.com/NixOS/nixpkgs/blob/9c213ed8beda030e6fbc43456ccba0a70b90077f/pkgs/applications/editors/vscode/extensions/vscode-utils.nix#L44 

I think we can add it here.
