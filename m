From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 06:36:55 +0000
Message-ID: <330589.rc1694111289@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694111289
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -21,21 +21,26 @@
> [...]
>  
> +  libBuildHelper = import ./lib-build-helper.nix { inherit lib; };
> +
>  in
>  
> +libBuildHelper.adaptMkDerivation { } stdenv.mkDerivation (finalAttrs:
> +
>  { pname

definition `version` is not used
