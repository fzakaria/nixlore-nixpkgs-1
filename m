From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: update configuration format
Date: Mon, 03 Feb 2025 18:26:27 +0000
Message-ID: <379151.rc1939839259@nixpkgs.nixlore.dev>
In-Reply-To: <379151.patch.e8a6c13edd98@nixpkgs.nixlore.dev>
References: <379151@nixpkgs.nixlore.dev> <379151.patch.e8a6c13edd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379151#discussion_r1939839259
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -20,39 +20,40 @@ let
>  
>    mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
>  
> -  # Basically a tinkered lib.generators.mkKeyValueDefault
> -  # It either serializes a top-level definition "key: { values };"
> -  # or an expression "key = { values };"
> -  mkAttrsString =

Why was this comment removed?
