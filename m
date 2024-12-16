From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matio: 1.5.27 -> 1.5.28
Date: Mon, 16 Dec 2024 06:04:41 +0000
Message-ID: <365141.rc1886223748@nixpkgs.nixlore.dev>
In-Reply-To: <365141.patch.509652f8dbdc@nixpkgs.nixlore.dev>
References: <365141@nixpkgs.nixlore.dev> <365141.patch.509652f8dbdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365141#discussion_r1886223748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
> @@ -1,10 +1,10 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "matio";
> -  version = "1.5.27";
> +  version = "1.5.28";
>    src = fetchurl {
>      url = "mirror://sourceforge/matio/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-CmqgCxjEUStjqNJ5BrB5yMbtQdSyhE96SuWY4Y0i07M=";
> +    sha256 = "sha256-naaYk0ohVprwWOY0hWRmb0UCnmwrCHjKDY+WCb93uNg=";

```suggestion
    hash = "sha256-naaYk0ohVprwWOY0hWRmb0UCnmwrCHjKDY+WCb93uNg=";
```
