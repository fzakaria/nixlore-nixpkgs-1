From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tritty: init at 1.0+12
Date: Sat, 17 Feb 2024 13:35:23 +0000
Message-ID: <289098.rc1493338198@nixpkgs.nixlore.dev>
In-Reply-To: <289098.patch.31da8a785e9b@nixpkgs.nixlore.dev>
References: <289098@nixpkgs.nixlore.dev> <289098.patch.31da8a785e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289098#discussion_r1493338198
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tritty/package.nix b/pkgs/by-name/tr/tritty/package.nix
> @@ -0,0 +1,43 @@
> +{ callPackage, fetchFromGitHub, lib, stdenv }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tritty";
> +  # The number after + indicates the number of commits since the release.
> +  version = "1.0+12";

After reading about [Package naming](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) in the nixpkgs README.md I wonder whether the version for 
I'd like to suggest to use the following version, which would follow the recommendations given in the section [**Package naming**](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming) of the nixpkgs README.md.

What are your thoughts on this, @roberth?

```suggestion
  version = "1.0-unstable-2018-12-06";
```
