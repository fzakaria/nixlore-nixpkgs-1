From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbd: init at 1.37
Date: Wed, 21 Feb 2024 06:06:59 +0000
Message-ID: <290280.rc1496956008@nixpkgs.nixlore.dev>
In-Reply-To: <290280.rc1496564726@nixpkgs.nixlore.dev>
References: <290280@nixpkgs.nixlore.dev> <290280.rc1496564726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290280#discussion_r1496956008
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbd/package.nix b/pkgs/by-name/sb/sbd/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sbd";
> +  version = "1.36";

> Is it available on archive.org?

Not sure if using archive.org could be a clean way. The best approach could be downloading the 1.37 and upload it on packetstormsecurity if possible
