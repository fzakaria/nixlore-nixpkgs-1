From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.nsd.vscode-epics: init at 1.1.0
Date: Fri, 15 Aug 2025 11:02:51 +0000
Message-ID: <355941.rc2278800023@nixpkgs.nixlore.dev>
In-Reply-To: <355941.patch.c45a3c360458@nixpkgs.nixlore.dev>
References: <355941@nixpkgs.nixlore.dev> <355941.patch.c45a3c360458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355941#discussion_r2278800023
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3803,6 +3801,20 @@ let
>          };
>        };
>  
> +      nsd.vscode-epics = buildVscodeMarketplaceExtension {

The document recommends using a separate file.


https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/vscode/extensions#visual-studio-code-extensions
