From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosubst2: init at 0-unstable-2022-07-04
Date: Fri, 15 Nov 2024 01:59:57 +0000
Message-ID: <355211.rc1843095961@nixpkgs.nixlore.dev>
In-Reply-To: <355211.rc1841917023@nixpkgs.nixlore.dev>
References: <355211@nixpkgs.nixlore.dev> <355211.rc1841917023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355211#discussion_r1843095961
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosubst2/package.nix b/pkgs/by-name/au/autosubst2/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  haskellPackages,
> +  fetchFromGitHub,
> +}:
> +
> +haskellPackages.mkDerivation {
> +  pname = "autosubst2";
> +  version = "unstable-2022-07-04";

Hi @pluiedev ! Thanks for the review! I am not sure about this. Is there a concrete standard for this version number for unstable packages? I have seen both versions (`unstable-` and `0-unstable-`) of the version number in many packages.
