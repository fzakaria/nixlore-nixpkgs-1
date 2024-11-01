From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.sainnhe.gruvbox-material: init at 6.5.2
Date: Fri, 01 Nov 2024 03:09:41 +0000
Message-ID: <350464.rc1825381012@nixpkgs.nixlore.dev>
In-Reply-To: <350464.patch.c952a4bfdbec@nixpkgs.nixlore.dev>
References: <350464@nixpkgs.nixlore.dev> <350464.patch.c952a4bfdbec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350464#discussion_r1825381012
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4133,6 +4133,21 @@ let
> [...]
> +        mktplcRef = {
> +          name = "gruvbox-material";
> +          publisher = "sainnhe";
> +          version = "6.5.2";
> +          hash = "sha256-D+SZEQQwjZeuyENOYBJGn8tqS3cJiWbEkmEqhNRY/i4=";
> +        };
> +        meta = {
> +          description = "Gruvbox with Material Palette";

This doesn't say it's a VSCode extension. Please read the README in this directory.
