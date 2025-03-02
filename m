From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnotify: 0.8.3 -> 0.8.4
Date: Sun, 02 Mar 2025 19:35:56 +0000
Message-ID: <384286.rc1976699467@nixpkgs.nixlore.dev>
In-Reply-To: <384286.rc1976502011@nixpkgs.nixlore.dev>
References: <384286@nixpkgs.nixlore.dev> <384286.rc1976502011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384286#discussion_r1976699467
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
>        ninja
>        pkg-config
>        libxslt
> -      docbook-xsl-ns
> +      docbook_xsl

Reverted just this patch and switched back to `xsl-ns`.
