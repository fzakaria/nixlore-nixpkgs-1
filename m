From: "lutzberger" <lutzberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Fri, 19 Jul 2024 04:11:25 +0000
Message-ID: <327902.rc1683757465@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682962339@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682962339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1683757465
X-GitHub-Login: lutzberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  cmake,
> +  texliveSmall,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "mingtest";
> +  version = "0.1.9-4";

Yes, 0.1.9 is the same version as on the git repository and the "-<number>" are regarding to changes in packages.nix.
