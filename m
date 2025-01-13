From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Mon, 13 Jan 2025 06:25:06 +0000
Message-ID: <373209.rc1912704616@nixpkgs.nixlore.dev>
In-Reply-To: <373209.rc1912536886@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev> <373209.rc1912536886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#discussion_r1912704616
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      zstd
>      pkg-config
> +    fontconfig # fc-match

> Are you sure? The build result depends on fontconfig-lib.

You are right, I was mistaken. Thanks :+1: .
