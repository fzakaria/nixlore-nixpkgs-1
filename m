From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-intro-and-ref: init at 0.0-unstable-2024-08-31
Date: Tue, 29 Oct 2024 04:16:08 +0000
Message-ID: <349765.rc1820058937@nixpkgs.nixlore.dev>
In-Reply-To: <349765.rc1818709564@nixpkgs.nixlore.dev>
References: <349765@nixpkgs.nixlore.dev> <349765.rc1818709564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349765#discussion_r1820058937
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-intro-and-ref/package.nix b/pkgs/by-name/c-/c-intro-and-ref/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchurl,
> +}:
> +let
> +  rev = "c65c03ca794b37247fbd4c13c23f315a95809eaa";
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "c-intro-and-ref";
> +  version = "0.0";

But the FTP service of GNU, whose mirrors are well supported in Nixpkgs, just [supplies version 0.0 as the only release](https://ftp.gnu.org/gnu/c-intro-and-ref/). 🤷‍♂️ The upstream repo does have [updates](https://git.savannah.nongnu.org/cgit/c-intro-and-ref.git/log/), though.
