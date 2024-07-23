From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: rework
Date: Tue, 23 Jul 2024 00:18:30 +0000
Message-ID: <329237.rc1687270681@nixpkgs.nixlore.dev>
In-Reply-To: <329237.rc1687238090@nixpkgs.nixlore.dev>
References: <329237@nixpkgs.nixlore.dev> <329237.rc1687238090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329237#discussion_r1687270681
X-GitHub-Login: AndersonTorres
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

`lib` is tipically the first parameter around Nixpkgs.

Further, `pkgs` was deleted.
