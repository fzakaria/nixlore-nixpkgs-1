From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stormchecker: init at 1.10.0
Date: Wed, 25 Jun 2025 06:30:07 +0000
Message-ID: <419571.rc2165897511@nixpkgs.nixlore.dev>
In-Reply-To: <419571.r2956806192@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev> <419571.r2956806192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571#discussion_r2165897511
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stormchecker/carl.nix b/pkgs/by-name/st/stormchecker/carl.nix
> @@ -0,0 +1,60 @@
> [...]
> +  gmp,
> +  ginac,
> +  eigen,
> +  replaceVars,
> +  gtest,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv (second codeblock in that chapter)
