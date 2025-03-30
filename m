From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions-update: improve
Date: Sun, 30 Mar 2025 20:55:43 +0000
Message-ID: <394390.rc2020250890@nixpkgs.nixlore.dev>
In-Reply-To: <394390.patch.e69411fb2b07@nixpkgs.nixlore.dev>
References: <394390@nixpkgs.nixlore.dev> <394390.patch.e69411fb2b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394390#discussion_r2020250890
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_batch_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_batch_update.py
> @@ -0,0 +1,117 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i python3 -p nix python3 python3Packages.loguru nix-search-tv vscode-extensions-update

Missing gitMinimal input
