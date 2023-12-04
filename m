From: "lcscosta" <lcscosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Mon, 04 Dec 2023 01:05:57 +0000
Message-ID: <271493.rc1413275259@nixpkgs.nixlore.dev>
In-Reply-To: <271493.rc1412552334@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.rc1412552334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1413275259
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/en-croissant/default.nix b/pkgs/games/en-croissant/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, openssl_1_1
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "en-croissant";
> +  version = "0.7.1";
> +
> +  src = fetchurl {

Hi @kirillrdy, thank you very much for your revision. I checked, and building from source doesn't require this deprecated version of OpenSSL. I will work on this throughout the week.
