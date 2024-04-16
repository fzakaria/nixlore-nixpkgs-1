From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions.pkief.material-{icon-theme,product-icons}: bump versions
Date: Tue, 16 Apr 2024 15:50:47 +0000
Message-ID: <274852.rc1567598957@nixpkgs.nixlore.dev>
In-Reply-To: <274852.patch.3407cc90c384@nixpkgs.nixlore.dev>
References: <274852@nixpkgs.nixlore.dev> <274852.patch.3407cc90c384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274852#discussion_r1567598957
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3327,23 +3327,29 @@ let
> [...]
> -          version = "1.5.0";
> -          sha256 = "sha256-gKU21OS2ZFyzCQVQ1fa3qlahLBAcJaHDEcz7xof3P4A=";
> +          version = "1.7.0";
> +          sha256 = "sha256-F6sukBQ61pHoKTxx88aa8QMLDOm9ozPF9nonIH34C7Q=";
>          };
>          meta = {
> +          description = "Material Design product icon theme for VSCode";
> +          homepage = "https://github.com/PKief/vscode-material-product-icons/blob/main/README.md";

```suggestion
          homepage = "https://github.com/PKief/vscode-material-product-icons/";
```
