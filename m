From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Avoid top-level `with ...;` in several packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 03:40:23 +0000
Message-ID: <299284.rc1542271809@nixpkgs.nixlore.dev>
In-Reply-To: <299284.rc1542216648@nixpkgs.nixlore.dev>
References: <299284@nixpkgs.nixlore.dev> <299284.rc1542216648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299284#discussion_r1542271809
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -5,11 +5,20 @@
>  , simdExtensions ? null
>  }:
>  
> -with rec {

It's a thing! It's a way to do it!
