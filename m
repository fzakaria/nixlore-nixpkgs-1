From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adopt elisp packages
Date: Mon, 22 Jul 2024 23:35:21 +0000
Message-ID: <329249.rc1687244521@nixpkgs.nixlore.dev>
In-Reply-To: <329249.rc1687241976@nixpkgs.nixlore.dev>
References: <329249@nixpkgs.nixlore.dev> <329249.rc1687241976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329249#discussion_r1687244521
X-GitHub-Login: jtbx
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

It's nothing major, it could be put in a separate commit if it really matters but it's only three lines.
