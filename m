From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 10:19:29 +0000
Message-ID: <371092.rc2187060293@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187026642@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187026642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187060293
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  ];
> +
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +  ];
> +
> +  nativeBuildInputs = [
> +    buildPackages.buildPackages.meson

You could even just put it in depsBuildBuild and let splicing work. Should have a comment though.
