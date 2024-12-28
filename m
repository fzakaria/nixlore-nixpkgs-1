From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Sat, 28 Dec 2024 15:24:55 +0000
Message-ID: <368294.rc1898941911@nixpkgs.nixlore.dev>
In-Reply-To: <368294.rc1898940959@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev> <368294.rc1898940959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#discussion_r1898941911
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -10,33 +10,23 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "atf";
> -  version = "0.21-unstable-2021-09-01"; # Match the commit used in FreeBSD’s port.
> +  version = "0.22-unstable-2024-12-26";

The unstable fix some test.
