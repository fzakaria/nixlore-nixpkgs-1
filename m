From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Emacs: update elisp
Date: Sun, 26 May 2024 03:43:32 +0000
Message-ID: <313832.rc1615015674@nixpkgs.nixlore.dev>
In-Reply-To: <313832.r2079357028@nixpkgs.nixlore.dev>
References: <313832@nixpkgs.nixlore.dev> <313832.r2079357028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313832#discussion_r1615015674
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.nix3.sh b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.nix3.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix
> +#! nix shell nixpkgs#bash nixpkgs#curl nixpkgs#nix nixpkgs#coreutils --command bash
> +set -euxo pipefail
> +
> +# Since Nix3 is not in the default installation, the original
> +# ./update-from-overlay can't be updated. Instead of it, let's create a wrapper!

Based on the shebang above, `flake` is more accurate than `Nix3` here because you can still use `<nixpkgs>` in a Nix3 CLI.
