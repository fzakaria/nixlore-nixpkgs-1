From: "manipuladordedados" <manipuladordedados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emiluaPlugins: introduce botan and secp256k1
Date: Sat, 21 Sep 2024 21:05:50 +0000
Message-ID: <342594.rc1769654086@nixpkgs.nixlore.dev>
In-Reply-To: <342594.rc1769643453@nixpkgs.nixlore.dev>
References: <342594@nixpkgs.nixlore.dev> <342594.rc1769643453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342594#discussion_r1769654086
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/emilua-plugins/secp256k1/default.nix b/pkgs/development/emilua-plugins/secp256k1/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    luajit_openresty
> +    openssl
> +    boost
> +  ];
> +
> +  nativeBuildInputs = [
> +    gperf
> +    gawk

It is necessary, I tested it.
