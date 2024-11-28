From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlvncc: unstable-2023-01-05 -> unstable-2024-11-24
Date: Thu, 28 Nov 2024 23:15:32 +0000
Message-ID: <357566.rc1862750664@nixpkgs.nixlore.dev>
In-Reply-To: <357566.patch.9d34f3ceb56e@nixpkgs.nixlore.dev>
References: <357566@nixpkgs.nixlore.dev> <357566.patch.9d34f3ceb56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357566#discussion_r1862750664
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
> @@ -24,13 +24,13 @@
>  }:
>  stdenv.mkDerivation {
>    pname = "wlvncc";
> -  version = "unstable-2023-01-05";
> +  version = "unstable-2024-11-23";

Nit: Should be `0-unstable-2024-11-23`, see https://github.com/NixOS/nixpkgs/blob/522d5d85db83d3c9960edbedf1ba5a1b2001707d/pkgs/README.md#versioning .
