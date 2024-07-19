From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Fri, 19 Jul 2024 04:28:56 +0000
Message-ID: <327902.rc1683765887@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682962339@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682962339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1683765887
X-GitHub-Login: jackyliu16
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

Please just remove it, it's unnecessary to do this.
