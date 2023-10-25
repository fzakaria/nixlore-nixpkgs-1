From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-nord: init at unstable-2021-07-27, fcitx5-material-color: init at 0.2.1
Date: Wed, 25 Oct 2023 11:44:32 +0000
Message-ID: <263319.rc1371600109@nixpkgs.nixlore.dev>
In-Reply-To: <263319.patch.29e19d0aba1f@nixpkgs.nixlore.dev>
References: <263319@nixpkgs.nixlore.dev> <263319.patch.29e19d0aba1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263319#discussion_r1371600109
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-nord/package.nix b/pkgs/by-name/fc/fcitx5-nord/package.nix
> @@ -0,0 +1,28 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fcitx5-nord";
> +  version = "unstable-20210727";

`version` here should be `unstable-2021-07-27`

<https://nixos.org/manual/nixpkgs/stable/#sec-package-naming>
_If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format._
