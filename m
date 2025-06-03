From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:07:01 +0000
Message-ID: <406740.rc2125087993@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124067724@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124067724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125087993
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
> @@ -0,0 +1,91 @@
> [...]
> +        license_path = lib.mkDefault null;
> +      }
> +      {
> +        shortName = {
> +          "CUDA Toolkit" = 1;
> +          "${legacy.shortName}" = 1;
> +          "${generic.shortName}" = 1;
> +          "MIT" = 1;

For homogeneity I guess, treated the file as fancy JSON
