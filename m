From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Emacs: update elisp
Date: Sun, 26 May 2024 13:48:29 +0000
Message-ID: <313832.rc1615207363@nixpkgs.nixlore.dev>
In-Reply-To: <313832.rc1615015674@nixpkgs.nixlore.dev>
References: <313832@nixpkgs.nixlore.dev> <313832.rc1615015674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313832#discussion_r1615207363
X-GitHub-Login: AndersonTorres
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

I will rename it, then.
