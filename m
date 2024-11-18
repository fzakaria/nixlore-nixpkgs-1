From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falkor: init at 0.0.92
Date: Mon, 18 Nov 2024 17:14:53 +0000
Message-ID: <357021.rc1846970829@nixpkgs.nixlore.dev>
In-Reply-To: <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev> <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021#discussion_r1846970829
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  fetchurl,
> +  electron,
> +  dpkg,
> +  makeWrapper,
> +  commandLineArgs ? "",
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
