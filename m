From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.equinusocio.vsc-material-theme*: remove
Date: Fri, 28 Feb 2025 23:12:03 +0000
Message-ID: <385914.rc1976105250@nixpkgs.nixlore.dev>
In-Reply-To: <385914.rc1976099389@nixpkgs.nixlore.dev>
References: <385914@nixpkgs.nixlore.dev> <385914.rc1976099389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385914#discussion_r1976105250
X-GitHub-Login: matteo-pacini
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

I don't mind doing it, to learn more about the process - should I move those two throws in here? (same file)
https://github.com/matteo-pacini/nixpkgs/blob/master/pkgs/applications/editors/vscode/extensions/default.nix#L5687-L5701

![image](https://github.com/user-attachments/assets/020a48b9-47ec-4712-8575-cded7c912e0c)
