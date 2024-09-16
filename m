From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Emacs: use --replace-warn instead of deprecated --replace
Date: Mon, 16 Sep 2024 22:30:04 +0000
Message-ID: <341656.rc1762038725@nixpkgs.nixlore.dev>
In-Reply-To: <341656.rc1759642175@nixpkgs.nixlore.dev>
References: <341656@nixpkgs.nixlore.dev> <341656.rc1759642175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341656#discussion_r1762038725
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -136,288 +144,379 @@ let
> [...]
> +    ];
> +
> +  buildInputs =
> +    [
> +      gettext
> +      gnutls
> +      (lib.getDev harfbuzz)
> +      jansson

Done. In a sense.
