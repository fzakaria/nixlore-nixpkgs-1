From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 25.1 -> 26.0
Date: Thu, 07 Dec 2023 07:20:38 +0000
Message-ID: <272548.rc1418488915@nixpkgs.nixlore.dev>
In-Reply-To: <272548.patch.f5375ec98618@nixpkgs.nixlore.dev>
References: <272548@nixpkgs.nixlore.dev> <272548.patch.f5375ec98618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272548#discussion_r1418488915
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -33,14 +33,14 @@ let
> [...]
>  
>    src = fetchurl {
>      urls = [
>        "https://bitcoincore.org/bin/bitcoin-core-${version}/bitcoin-${version}.tar.gz"
>      ];
>      # hash retrieved from signed SHA256SUMS
> -    sha256 = "bec2a598d8dfa8c2365b77f13012a733ec84b8c30386343b7ac1996e901198c9";
> +    sha256 = "ab1d99276e28db62d1d9f3901e85ac358d7f1ebcb942d348a9c4e46f0fcdc0a1";

matches the hash I expected
