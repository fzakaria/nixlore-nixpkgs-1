From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xtensor-blas: init at 0.21.0
Date: Wed, 18 Jun 2025 18:49:00 +0000
Message-ID: <417857.rc2155273903@nixpkgs.nixlore.dev>
In-Reply-To: <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
References: <417857@nixpkgs.nixlore.dev> <417857.patch.bed3f503627c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417857#discussion_r2155273903
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor-blas/package.nix b/pkgs/by-name/xt/xtensor-blas/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "xtensor-blas";
> +  version = "0.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "xtensor-stack";
> +    repo = "xtensor-blas";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
