From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.0.5 -> 4.0.7
Date: Mon, 31 Mar 2025 07:09:10 +0000
Message-ID: <394681.rc2020504071@nixpkgs.nixlore.dev>
In-Reply-To: <394681.patch.729c55e7cca1@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev> <394681.patch.729c55e7cca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681#discussion_r2020504071
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -63,6 +64,12 @@ stdenv.mkDerivation rec {
>      ./export-pkg-config-full-paths.patch
>      # Use 'sparsehash' package.
>      ./use-sparsehash-package.patch
> +

```suggestion

# https://github.com/mapnik/mapnik/pull/4500
```
