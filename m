From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnu-cobol: 3.1.2 -> 3.2, rename, reformat, add NIST tests
Date: Sun, 07 Jul 2024 17:26:46 +0000
Message-ID: <325294.rc1667734215@nixpkgs.nixlore.dev>
In-Reply-To: <325294.patch.0e197ffeae15@nixpkgs.nixlore.dev>
References: <325294@nixpkgs.nixlore.dev> <325294.patch.0e197ffeae15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325294#discussion_r1667734215
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/package.nix b/pkgs/by-name/gn/gnucobol/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +  # test
> +  perl,
> +}:
> +
> +let
> +  nistTestSuite = stdenv.mkDerivation {
> +    pname = "gnucobol-nist-test-suite";
> +    version = "foo";

Maybe use the date? `unstable-xxxx-xx-xx`
