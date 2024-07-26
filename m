From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgssglue: 0.4 -> 0.9; build from source
Date: Fri, 26 Jul 2024 08:31:09 +0000
Message-ID: <330095.rc1692702953@nixpkgs.nixlore.dev>
In-Reply-To: <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
References: <330095@nixpkgs.nixlore.dev> <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330095#discussion_r1692702953
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -1,13 +1,36 @@
> [...]
> +  libkrb5,
> +}:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "libgssglue";
> -  version = "0.4";
> +  version = "0.9.1";

Latest version is 0.9 according to upstream https://gitlab.com/gsasl/libgssglue/-/releases

```suggestion
  version = "0.9";
```
