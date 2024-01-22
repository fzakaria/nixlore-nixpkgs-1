From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweet: 3.0 -> 4.0
Date: Mon, 22 Jan 2024 01:09:40 +0000
Message-ID: <282704.rc1461250594@nixpkgs.nixlore.dev>
In-Reply-To: <282704.patch.febed1adb116@nixpkgs.nixlore.dev>
References: <282704@nixpkgs.nixlore.dev> <282704.patch.febed1adb116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282704#discussion_r1461250594
X-GitHub-Login: h7x4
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

Since this PR already has some cleanup, would you mind editing it to use `finalAttrs` as well?

No big deal if you feel like it's enough cleanup as it is.
