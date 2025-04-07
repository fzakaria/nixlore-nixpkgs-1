From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update knots to `28.1.knots20250305`
Date: Mon, 07 Apr 2025 12:25:48 +0000
Message-ID: <396795.rc2031131609@nixpkgs.nixlore.dev>
In-Reply-To: <396795.rc2031004185@nixpkgs.nixlore.dev>
References: <396795@nixpkgs.nixlore.dev> <396795.rc2031004185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396795#discussion_r2031131609
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin-knots/default.nix b/pkgs/applications/blockchains/bitcoin-knots/default.nix
> @@ -26,11 +26,11 @@
> [...]
> -  version = "26.1.knots20240325";
> +  version = "28.1.knots20250305";
>  
>    src = fetchurl {
> -    url = "https://bitcoinknots.org/files/26.x/${version}/bitcoin-${version}.tar.gz";
> -    hash = "sha256-PqpePDna2gpCzF2K43N4h6cV5Y9w/e5ZcUvaNEaFaIk=";
> +    url = "https://bitcoinknots.org/files/28.x/${version}/bitcoin-${version}.tar.gz";
> +    hash = "0gifczqd5mhsa6dlq88cpliarz01yxc4jhjk8mp16cfy3mzwg0jh";

> Hey, I'm absolutely not familiar with NixOS, I have used this command to generate the hash `nix-hash --type sha256 --base32` but I don't get the same type of hash.

Make the hash an empty string, try to build the package, it will error and give you the hash it got, which you in turn put in  here.
