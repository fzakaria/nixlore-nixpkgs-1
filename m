From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Fri, 19 Jul 2024 04:26:25 +0000
Message-ID: <327902.rc1683764568@nixpkgs.nixlore.dev>
In-Reply-To: <327902.rc1682962339@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.rc1682962339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1683764568
X-GitHub-Login: Aleksanaa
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

You also from Arch Linux? We don't add that here, just upstream version
