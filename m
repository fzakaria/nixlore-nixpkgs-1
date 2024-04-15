From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebuild-mode: 1.67 -> 1.70
Date: Mon, 15 Apr 2024 14:01:40 +0000
Message-ID: <300551.rc1565852247@nixpkgs.nixlore.dev>
In-Reply-To: <300551.rc1546065157@nixpkgs.nixlore.dev>
References: <300551@nixpkgs.nixlore.dev> <300551.rc1546065157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300551#discussion_r1565852247
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
> @@ -1,27 +1,36 @@
> [...]
> +  writeText,
> +}:
>  
> -melpaBuild rec {
> -  pname = "ebuild-mode";
> -  version = "1.67";
> +let
> +  argset = {

I don't think this is harder than the conventional `rec`, since it is more explicit.
However, I will revert this, since you, the maintainer, do not feel OK with this hack.
