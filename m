From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Fri, 12 Sep 2025 14:57:11 +0000
Message-ID: <424753.rc2344507213@nixpkgs.nixlore.dev>
In-Reply-To: <424753.rc2320788665@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.rc2320788665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2344507213
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/cellservdb.nix b/pkgs/servers/openafs/cellservdb.nix
> @@ -0,0 +1,23 @@
> +{
> +  fetchurl,
> +  lib,
> +}:
> +let
> +  version = "2023-10-31";

I've updated CellServDB to 2025-08-16 and used https://grand.central.org.
