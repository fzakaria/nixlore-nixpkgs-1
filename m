From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-epp-go
Date: Mon, 16 Oct 2023 04:16:48 +0000
Message-ID: <261156.rc1360086328@nixpkgs.nixlore.dev>
In-Reply-To: <261156.rc1359795637@nixpkgs.nixlore.dev>
References: <261156@nixpkgs.nixlore.dev> <261156.rc1359795637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261156#discussion_r1360086328
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/auto-epp-go/default.nix b/pkgs/tools/system/auto-epp-go/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lib, fetchurl, autoPatchelfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "auto-epp-go";
> +  version = "0.1.1-1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/tfkhdyt/auto-epp-go/releases/download/v${version}/auto-epp-go-v${version}-linux-amd64.tar.gz";

Updated
