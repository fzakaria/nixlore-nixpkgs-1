From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightningstream: init at 0.4.3
Date: Tue, 04 Mar 2025 11:34:24 +0000
Message-ID: <385065.rc1979246767@nixpkgs.nixlore.dev>
In-Reply-To: <385065.rc1977506254@nixpkgs.nixlore.dev>
References: <385065@nixpkgs.nixlore.dev> <385065.rc1977506254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385065#discussion_r1979246767
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning/package.nix b/pkgs/by-name/li/lightning/package.nix
> @@ -1,10 +1,11 @@
> [...]
> +  libbfd,
>    libiberty,
> +  libopcodes,
> +  nix-update-script,
>    stdenv,
> -  libbfd,
>    zlib,
>  }:

This shouldn't have made it in here in the first place! removed
