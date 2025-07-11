From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: enable SASL GSSAPI support
Date: Fri, 11 Jul 2025 12:21:40 +0000
Message-ID: <424300.rc2200585789@nixpkgs.nixlore.dev>
In-Reply-To: <424300.patch.e57dcc9d0dc2@nixpkgs.nixlore.dev>
References: <424300@nixpkgs.nixlore.dev> <424300.patch.e57dcc9d0dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424300#discussion_r2200585789
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdkafka/package.nix b/pkgs/by-name/rd/rdkafka/package.nix
> @@ -39,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
>      zstd
>      openssl
>      curl
> +    cyrus_sasl
> +    pkg-config

Nope, `pkg-config` belongs to `nativeBuildInputs`
