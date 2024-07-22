From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: rework
Date: Mon, 22 Jul 2024 23:23:16 +0000
Message-ID: <329237.rc1687238090@nixpkgs.nixlore.dev>
In-Reply-To: <329237.patch.e74f8c427e00@nixpkgs.nixlore.dev>
References: <329237@nixpkgs.nixlore.dev> <329237.patch.e74f8c427e00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329237#discussion_r1687238090
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -1,9 +1,10 @@
>  {
> +  lib,
> +  codeium,
>    fetchFromGitHub,
>    melpaBuild,
> -  pkgs,
> -  lib,

Ideally, we should not move parameters around.
