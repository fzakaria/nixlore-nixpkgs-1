From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adopt elisp packages
Date: Mon, 22 Jul 2024 23:45:49 +0000
Message-ID: <329249.rc1687250753@nixpkgs.nixlore.dev>
In-Reply-To: <329249.rc1687241976@nixpkgs.nixlore.dev>
References: <329249@nixpkgs.nixlore.dev> <329249.rc1687241976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329249#discussion_r1687250753
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
> @@ -1,9 +1,10 @@
>  {
>    lib,
> -  melpaBuild,
>    fetchFromGitHub,
> -  pkg-config,
>    libffi,
> +  melpaBuild,
> +  pkg-config,

Since I will be the maintainer of this package, let me keep this in my personal style.
