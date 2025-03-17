From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Mon, 17 Mar 2025 11:17:46 +0000
Message-ID: <389585.rc1998518333@nixpkgs.nixlore.dev>
In-Reply-To: <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev> <389585.patch.7267da65b7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#discussion_r1998518333
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py b/pkgs/by-name/vs/vscode-extensions-update/vscode_extensions_update.py
> @@ -0,0 +1,263 @@
> [...]
> +class VSCodeExtensionUpdater:
> +    """
> +    A class to manage updating VSCode extension versions in a Nix environment.
> +    """
> +
> +    def __init__(self):
> +        self.parser = argparse.ArgumentParser(
> +            description="Update VSCode extension version in Nix."

This script is specific to nixpkgs, and acts on Nix expressions and not the user’s configuration.
```suggestion
            description="Update VSCode extension version in nixpkgs."
```
