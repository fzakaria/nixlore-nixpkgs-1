From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.equinusocio.vsc-material-theme*: remove
Date: Fri, 28 Feb 2025 23:09:40 +0000
Message-ID: <385914.rc1976104067@nixpkgs.nixlore.dev>
In-Reply-To: <385914.rc1976099389@nixpkgs.nixlore.dev>
References: <385914@nixpkgs.nixlore.dev> <385914.rc1976099389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385914#discussion_r1976104067
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1780,23 +1780,8 @@ let
> [...]
> -          description = "Material Theme Icons, the most epic icons theme for Visual Studio Code and Material Theme";
> -          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Equinusocio.vsc-material-theme-icons";
> -          homepage = "https://github.com/material-theme/vsc-material-theme-icons";
> -          license = lib.licenses.asl20;
> -          maintainers = [ lib.maintainers.themaxmur ];
> -        };
> -      };
> +      equinusocio.vsc-material-theme = throw "'equinusocio.vsc-material-theme' has been removed due to security concerns. The extension contained potentially malicious code and was taken down."; # Added 2025-02-28

Indeed, I forgot that. I can fix that tomorrow unless someone else beat me to it before.
