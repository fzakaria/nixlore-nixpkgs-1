From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiledb: 0.10.1 -> 0.10.7
Date: Sun, 30 Mar 2025 21:13:14 +0000
Message-ID: <392607.rc2020253952@nixpkgs.nixlore.dev>
In-Reply-To: <392607.rc2020253436@nixpkgs.nixlore.dev>
References: <392607@nixpkgs.nixlore.dev> <392607.rc2020253436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392607#discussion_r2020253952
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiledb/package.nix b/pkgs/by-name/co/compiledb/package.nix
> @@ -7,18 +7,21 @@
> [...]
>    };
>  
> +  build-system = with python3Packages; [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
>    dependencies = with python3Packages; [

Nice spot 😄 it wasn't viewable in the diff
