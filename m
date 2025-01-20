From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Mon, 20 Jan 2025 23:38:54 +0000
Message-ID: <375220.rc1922912822@nixpkgs.nixlore.dev>
In-Reply-To: <375220.patch.1628102aec79@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev> <375220.patch.1628102aec79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#discussion_r1922912822
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crc-reveng/package.nix b/pkgs/by-name/cr/crc-reveng/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  stdenv,
> +  fetchzip,
> +  lib,
> +}:
> +stdenv.mkDerivation rec {

add finalAttrs pattern
