From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-treesitter grammars updater: avoid silent fails
Date: Sun, 18 May 2025 18:42:48 +0000
Message-ID: <408463.rc2094598386@nixpkgs.nixlore.dev>
In-Reply-To: <408463.patch.1a47b9efd078@nixpkgs.nixlore.dev>
References: <408463@nixpkgs.nixlore.dev> <408463.patch.1a47b9efd078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408463#discussion_r2094598386
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py b/pkgs/applications/editors/vim/plugins/utils/nvim-treesitter/update.py
> @@ -1,56 +1,58 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell update-shell.nix -i python
> +#!nix-shell ./update-shell.nix -i python

I had an error when nix couldn't find that file when I run the updater from the root of nixpkgs. For some reason, it works with and without this change
