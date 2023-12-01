From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Fri, 01 Dec 2023 20:37:00 +0000
Message-ID: <271493.rc1412552334@nixpkgs.nixlore.dev>
In-Reply-To: <271493.patch.80efaa84dad2@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.patch.80efaa84dad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1412552334
X-GitHub-Login: kirillrdy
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

building from source is preferred approach in nixpkgs

https://github.com/franciscoBSalgueiro/en-croissant#building-from-source
