From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.moshfeu.compare-folders: init at 0.24.2
Date: Fri, 23 Feb 2024 22:08:45 +0000
Message-ID: <290057.rc1501221853@nixpkgs.nixlore.dev>
In-Reply-To: <290057.patch.ad5464deab15@nixpkgs.nixlore.dev>
References: <290057@nixpkgs.nixlore.dev> <290057.patch.ad5464deab15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290057#discussion_r1501221853
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2583,6 +2583,19 @@ let
> [...]
> +          name = "compare-folders";
> +          publisher = "moshfeu";
> +          version = "0.24.2";
> +          sha256 = "sha256-EiGuYRMN8bXq+Cya38U+dCX2W0wzIeP0yb39WBJaX1U=";
> +        };
> +
> +        meta = {
> +          license = lib.licenses.mit;

Please add missing meta information, just like pretty much all the other extensions in this file.
