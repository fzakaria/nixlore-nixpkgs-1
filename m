From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenraw: init at 0.3.7
Date: Thu, 01 Feb 2024 22:01:04 +0000
Message-ID: <284862.rc1475207968@nixpkgs.nixlore.dev>
In-Reply-To: <284862.patch.d224835fe81b@nixpkgs.nixlore.dev>
References: <284862@nixpkgs.nixlore.dev> <284862.patch.d224835fe81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284862#discussion_r1475207968
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libopenraw/package.nix b/pkgs/by-name/li/libopenraw/package.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, boost, gdk-pixbuf, glib, libjpeg, libxml2, lib, pkg-config
> +, cargo, rustc, ... }:

```suggestion
, cargo, rustc }:
```
