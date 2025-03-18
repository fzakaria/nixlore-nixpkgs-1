From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Tue, 18 Mar 2025 05:38:22 +0000
Message-ID: <389585.rc2000243792@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r2000243792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,327 @@
> [...]
> +        self.allow_pre_release = self.args.pre_release
> +        self.commit = self.args.commit
> +        self.extension_publisher = self._get_nix_vscode_extension_publisher()
> +        self.extension_name = self._get_nix_vscode_extension_name()
> +        self.extension_marketplace_id = (
> +            f"{self.extension_publisher}.{self.extension_name}"
> +        )
> +        if not self.attribute_path:

This can be moved earlier in the script.
