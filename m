From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Wed, 08 May 2024 15:40:56 +0000
Message-ID: <310138.rc1594249145@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.1a720b362b17@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.1a720b362b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1594249145
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-control-panel/package.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, dpkg
> +, makeWrapper
> +, autoPatchelfHook
> +, libgcc
> +, zlib

```suggestion
, autoPatchelfHook
, dpkg
, libgcc
, makeWrapper
, zlib
```
