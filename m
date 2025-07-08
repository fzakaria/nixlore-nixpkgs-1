From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eudic: resolve inability to play pronunciation audio
Date: Tue, 08 Jul 2025 16:04:28 +0000
Message-ID: <423322.rc2192909996@nixpkgs.nixlore.dev>
In-Reply-To: <423322.patch.419e511fc82f@nixpkgs.nixlore.dev>
References: <423322@nixpkgs.nixlore.dev> <423322.patch.419e511fc82f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423322#discussion_r2192909996
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -29,12 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "13.5.2";
>  
>    src = fetchurl {
> +    name = "eudic.deb";

I not sure but did this really work ?
or just rename of nobody
