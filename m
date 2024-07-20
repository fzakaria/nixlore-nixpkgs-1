From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.hsc3-mode: trivialBuild -> melpaBuild
Date: Sat, 20 Jul 2024 03:38:49 +0000
Message-ID: <328579.rc1685234029@nixpkgs.nixlore.dev>
In-Reply-To: <328579.patch.78b169669644@nixpkgs.nixlore.dev>
References: <328579@nixpkgs.nixlore.dev> <328579.patch.78b169669644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328579#discussion_r1685234029
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
> @@ -1,21 +1,23 @@
> [...]
>    packageRequires = [ haskell-mode ];
>  
> -  sourceRoot = "hsc3-${version}/emacs";
> -
>    meta = {
> -    homepage = "http://rd.slavepianos.org/?t=hsc3";
> +    inherit (hsc3.meta) homepage license;
>      description = "hsc3 mode package for Emacs";

AFAICR, guidelines require upper case for the first char.

```suggestion
    description = "Emacs mode for hsc3";
```
