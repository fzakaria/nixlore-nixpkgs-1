From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow providing a finalAttrs function
Date: Tue, 14 Jan 2025 15:29:08 +0000
Message-ID: <370232.rc1915047769@nixpkgs.nixlore.dev>
In-Reply-To: <370232.rc1914848558@nixpkgs.nixlore.dev>
References: <370232@nixpkgs.nixlore.dev> <370232.rc1914848558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370232#discussion_r1915047769
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -115,343 +120,343 @@ let
>      "build-system"
>    ];
>  
> -in
> -
> -{
> -  name ? "${attrs.pname}-${attrs.version}",
> +  genExtraAttrs =

Renamed to `transformAttrs`, couldn't think of anything better
