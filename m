From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 03:12:58 +0000
Message-ID: <351056.rc1978537979@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978537979
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-scripts-library.sh b/pkgs/applications/editors/emacs/elisp-packages/update-scripts-library.sh
> @@ -0,0 +1,112 @@
> +#!/usr/bin/env bash
> +
> +# This is a basic library that concentrates the main tasks of bulk updating.
> +# It is meant to be `source`d, so that it can be used in both
> +# batch and interactive environments.

If this script is only intended to be `source`ed, then there is no need to add a shebang.

If it is also intended to be used as an executable, then why not use `nix-shell` in the shebang?
