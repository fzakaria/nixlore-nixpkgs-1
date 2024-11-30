From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Sat, 30 Nov 2024 09:51:29 +0000
Message-ID: <303669.rc1864189562@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1853441244@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1853441244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1864189562
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,37 +1,131 @@
> [...]
> +        pytestCheckHook
> +        setuptools
> +        wcwidth
> +        xlib
> +        stdenv
> +        ;
> +      inherit (lib) licenses maintainers platforms;
> +      plover_stroke = mkDerivationWith buildPythonPackage rec {

done
