From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages_8_19.autosubst-ocaml: init at 1.1
Date: Tue, 12 Nov 2024 08:16:50 +0000
Message-ID: <355194.rc1837654975@nixpkgs.nixlore.dev>
In-Reply-To: <355194.patch.ba2661c453aa@nixpkgs.nixlore.dev>
References: <355194@nixpkgs.nixlore.dev> <355194.patch.ba2661c453aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355194#discussion_r1837654975
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/autosubst-ocaml/default.nix b/pkgs/development/coq-modules/autosubst-ocaml/default.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  mkCoqDerivation,
> +  coq,
> +  version ? null,
> +}:
> +
> +mkCoqDerivation {

Why do you use `mkCoqDerivation`? This looks like a plain OCaml program: `buildDunePackage` might be more suitable.
