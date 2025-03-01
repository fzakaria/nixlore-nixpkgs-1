From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add default.nix for nemodex-usb-flasher
Date: Sat, 01 Mar 2025 21:28:51 +0000
Message-ID: <365124.rc1976494427@nixpkgs.nixlore.dev>
In-Reply-To: <365124.patch.e02e61e99535@nixpkgs.nixlore.dev>
References: <365124@nixpkgs.nixlore.dev> <365124.patch.e02e61e99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365124#discussion_r1976494427
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nemodex-usb-flasher/default.nix b/pkgs/applications/misc/nemodex-usb-flasher/default.nix
> @@ -0,0 +1,57 @@
> +{
> +  pkgs ? import (builtins.fetchTarball {
> +    url = "https://nixos.org/channels/nixos-24.05/nixexprs.tar.xz";
> +    sha256 = "06g8b0ga935dnziyzhxznwcx1vb2clc84hcxwrcqb26lgjgwsgbf";
> +  }) { },
> +}:
> +
> +pkgs.stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation {
```
