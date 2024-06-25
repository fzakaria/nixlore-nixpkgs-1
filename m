From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reposilite: init at 3.5.13
Date: Tue, 25 Jun 2024 19:41:14 +0000
Message-ID: <320832.rc1653459594@nixpkgs.nixlore.dev>
In-Reply-To: <320832.patch.58a9a97b34fa@nixpkgs.nixlore.dev>
References: <320832@nixpkgs.nixlore.dev> <320832.patch.58a9a97b34fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320832#discussion_r1653459594
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/package.nix b/pkgs/by-name/re/reposilite/package.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchurl, makeWrapper, jre_headless }:
> +
> +stdenv.mkDerivation rec {

Could you use `finalAttrs`?
