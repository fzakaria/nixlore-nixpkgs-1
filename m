From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emiluaPlugins: introduce botan and secp256k1
Date: Fri, 20 Sep 2024 21:32:21 +0000
Message-ID: <342594.rc1769276847@nixpkgs.nixlore.dev>
In-Reply-To: <342594.patch.253688541aa3@nixpkgs.nixlore.dev>
References: <342594@nixpkgs.nixlore.dev> <342594.patch.253688541aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342594#discussion_r1769276847
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/emilua-plugins/botan/default.nix b/pkgs/development/emilua-plugins/botan/default.nix
> @@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
>      botan3
>      luajit_openresty
>      openssl
> +    boost

This should be in the other commit
