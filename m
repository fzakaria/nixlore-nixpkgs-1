From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: backport patch to fix tests
Date: Fri, 10 Nov 2023 13:26:43 +0000
Message-ID: <266483.rc1389391895@nixpkgs.nixlore.dev>
In-Reply-To: <266483.rc1388642556@nixpkgs.nixlore.dev>
References: <266483@nixpkgs.nixlore.dev> <266483.rc1388642556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266483#discussion_r1389391895
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -22,6 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-UN4zs+Rxh/bsLD1BQA+f1YN/UOJ6OB2HduhoetEp10Y=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/wolfSSL/wolfssl/commit/ca694938fd053a8557f9f08b1b4265292d8bef65.patch";

Done.
