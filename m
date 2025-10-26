From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.clldutils: 3.21.0 -> 3.24.2
Date: Sun, 26 Oct 2025 02:56:48 +0000
Message-ID: <420728.rc2463170301@nixpkgs.nixlore.dev>
In-Reply-To: <420728.patch.e185b875739c@nixpkgs.nixlore.dev>
References: <420728@nixpkgs.nixlore.dev> <420728.patch.e185b875739c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420728#discussion_r2463170301
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
> @@ -22,21 +22,21 @@
> [...]
>  
> -  nativeBuildInputs = [ setuptools ];
> +  build-system = [ setuptools ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      attrs
> +    bibtexparser_2

This is not allowed: https://nixos.org/manual/nixpkgs/stable/#contributing
