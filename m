From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-epp-go
Date: Sun, 15 Oct 2023 06:56:43 +0000
Message-ID: <261156.rc1359795637@nixpkgs.nixlore.dev>
In-Reply-To: <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
References: <261156@nixpkgs.nixlore.dev> <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261156#discussion_r1359795637
X-GitHub-Login: kirillrdy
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

it's preferred to build from source, rather than package binaries
