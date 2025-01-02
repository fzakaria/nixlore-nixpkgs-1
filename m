From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: fix cross-compile
Date: Thu, 02 Jan 2025 10:12:55 +0000
Message-ID: <370171.rc1900721271@nixpkgs.nixlore.dev>
In-Reply-To: <370171@nixpkgs.nixlore.dev>
References: <370171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370171#discussion_r1900721271
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
> @@ -42,12 +45,21 @@ stdenv.mkDerivation rec {
> [...]
> +
>    hardeningEnable = [ "pie" ];
>  
>    nativeBuildInputs = [
>      cmake
>      pkg-config
>      perl
> +    ragel

Why is this needed?
