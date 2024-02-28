From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uxn: mark as broken for Darwin
Date: Wed, 28 Feb 2024 15:40:21 +0000
Message-ID: <291631.rc1506168880@nixpkgs.nixlore.dev>
In-Reply-To: <291631.rc1505722407@nixpkgs.nixlore.dev>
References: <291631@nixpkgs.nixlore.dev> <291631.rc1505722407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291631#discussion_r1506168880
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ux/uxn/package.nix b/pkgs/by-name/ux/uxn/package.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "uxn";
> -  version = "unstable-2024-02-15";
> +  version = "0-unstable-2024-02-15";

Sorry. Fixup:

https://github.com/NixOS/nixpkgs/pull/292108
