From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: init at 12.1
Date: Wed, 20 Mar 2024 06:54:19 +0000
Message-ID: <293326.rc1531578499@nixpkgs.nixlore.dev>
In-Reply-To: <293326.rc1531118180@nixpkgs.nixlore.dev>
References: <293326@nixpkgs.nixlore.dev> <293326.rc1531118180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293326#discussion_r1531578499
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  makeWrapper,
> +  dotnet-sdk_8,
> +}:
> +stdenv.mkDerivation rec {

Great, thanks! I hadn't heard about that before, it's nice to learn new things! Fixed this.
