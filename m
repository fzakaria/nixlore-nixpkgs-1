From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qwerty-fr: init at 0.7.3
Date: Sat, 25 May 2024 02:08:51 +0000
Message-ID: <313260.rc1614244060@nixpkgs.nixlore.dev>
In-Reply-To: <313260.patch.bf0c89562b79@nixpkgs.nixlore.dev>
References: <313260@nixpkgs.nixlore.dev> <313260.patch.bf0c89562b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313260#discussion_r1614244060
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
> @@ -0,0 +1,32 @@
> +{ stdenv
> +, fetchurl
> +, lib
> +, unzip
> +,

This should probably either have the trailing comma and be formatted with `pkgs.nixfmt-rfc-style`, or not have the trailing comma
