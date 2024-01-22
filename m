From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweet: 3.0 -> 4.0
Date: Mon, 22 Jan 2024 01:26:27 +0000
Message-ID: <282704.rc1461258456@nixpkgs.nixlore.dev>
In-Reply-To: <282704.rc1461250594@nixpkgs.nixlore.dev>
References: <282704@nixpkgs.nixlore.dev> <282704.rc1461250594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282704#discussion_r1461258456
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet/default.nix b/pkgs/data/themes/sweet/default.nix
> @@ -1,29 +1,62 @@
> [...]
> +, stdenvNoCC
> +, fetchurl
> +, unzip
> +, gtk-engine-murrine
> +}:
>  
> -stdenv.mkDerivation rec {
> +stdenvNoCC.mkDerivation rec {

@h7x4 sure. I fixed it.
