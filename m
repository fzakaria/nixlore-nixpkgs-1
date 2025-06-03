From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:09:18 +0000
Message-ID: <406740.rc2125089584@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124064565@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124064565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125089584
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix b/pkgs/development/cuda-modules/_cuda/db/bootstrap/static.nix
> @@ -0,0 +1,91 @@
> [...]
> +      {
> +        compiled = lib.licenses.unfree;
> +        distribution_path = lib.mkDefault null;
> +        license_path = lib.mkDefault null;
> +      }
> +      {
> +        shortName = {
> +          "CUDA Toolkit" = 1;

On one hand yes. On the other, I'll be only importing `columnar.nix` for this constant throughout, despite the helpers aren't needed anywhere outside the schema... are you in favour of `unit` regardless?
