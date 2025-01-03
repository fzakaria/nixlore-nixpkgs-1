From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace direct PR references to commits in patches
Date: Fri, 03 Jan 2025 21:28:38 +0000
Message-ID: <370724.rc1902181098@nixpkgs.nixlore.dev>
In-Reply-To: <370724.patch.b812c65f8baa@nixpkgs.nixlore.dev>
References: <370724@nixpkgs.nixlore.dev> <370724.patch.b812c65f8baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370724#discussion_r1902181098
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2558,8 +2558,8 @@ self: super: {
>    # Fix build failures for ghc 9 (https://github.com/mokus0/polynomial/pull/20)
>    polynomial = appendPatch (fetchpatch {
>      name = "haskell-polynomial.20.patch";
> -    url = "https://github.com/mokus0/polynomial/pull/20.diff";
> -    sha256 = "1bwivimpi2hiil3zdnl5qkds1inyn239wgxbn3y8l2pwyppnnfl0";
> +    url = "https://github.com/mokus0/polynomial/compare/42fde2c9a72f449eeda4d534acfe64b8e92b5c27...109686b52c8bdace29f92f83d1458b33391e2afa.diff";
> +    hash = "sha256-gDpr7/X8Cor8sKs/noaw3sag28SF2vYHjRGKeGvcka8=";

The hash didn't change

```
$ nix hash to-sri --type sha256 1bwivimpi2hiil3zdnl5qkds1inyn239wgxbn3y8l2pwyppnnfl0
sha256-gDpr7/X8Cor8sKs/noaw3sag28SF2vYHjRGKeGvcka8=
```
