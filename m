From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: add mailutils support
Date: Thu, 02 May 2024 01:38:04 +0000
Message-ID: <307372.rc1586974143@nixpkgs.nixlore.dev>
In-Reply-To: <307372.rc1586341194@nixpkgs.nixlore.dev>
References: <307372@nixpkgs.nixlore.dev> <307372.rc1586341194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307372#discussion_r1586974143
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -221,52 +230,75 @@ mkDerivation (finalAttrs: {
> [...]
> +  ]
> +  ++ lib.optionals withImageMagick [
>      imagemagick
> -  ] ++ lib.optionals withPgtk [
> +  ]
> +  ++ lib.optionals withMailutils [
> +    mailutils
> +  ]

It is resolved by your latest commit.
