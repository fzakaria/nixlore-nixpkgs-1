From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Wed, 24 Apr 2024 13:39:10 +0000
Message-ID: <305096.rc1577912232@nixpkgs.nixlore.dev>
In-Reply-To: <305096.rc1577850529@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.rc1577850529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1577912232
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, perl538Packages
> +, perl
> +, installShellFiles
> +}:
> +
> +stdenv.mkDerivation rec {

> So `stdenvNoCC` with `dontInstall` is ok.

Obviously `buildPhase` is called `buildPhase` and `installPhase` is called `installPhase` for a reason...
