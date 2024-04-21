From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: apply `documentation.nixos.options.warningsAreErrors` to nix eval as well
Date: Sun, 21 Apr 2024 15:42:06 +0000
Message-ID: <305767.rc1573832390@nixpkgs.nixlore.dev>
In-Reply-To: <305767.rc1573818773@nixpkgs.nixlore.dev>
References: <305767@nixpkgs.nixlore.dev> <305767.rc1573818773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305767#discussion_r1573832390
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -109,6 +109,7 @@ let
>          } ''
>            export NIX_STORE_DIR=$TMPDIR/store
>            export NIX_STATE_DIR=$TMPDIR/state
> +          export NIX_ABORT_ON_WARN=true

Wait. We already have `documentation.nixos.options.warningsAreErrors` that defaults to true :eyes:

I'll look some more into this. Might be a regression.
