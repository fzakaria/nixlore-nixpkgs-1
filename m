From: "dehnert" <dehnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Thu, 04 Sep 2025 04:23:10 +0000
Message-ID: <424753.rc2320788665@nixpkgs.nixlore.dev>
In-Reply-To: <424753.patch.c51958d617b1@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.patch.c51958d617b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2320788665
X-GitHub-Login: dehnert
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

FWIW, https://grand.central.org/dl/cellservdb/CellServDB.2025-08-16 is now out. (See also https://lists.central.org/pipermail/cellservdb-announce/2025/000046.html)

(Also http://dl.central.org/ -- as opposed to https:// -- seems to be down at the moment. I've sent an email; I assume that's not expected to be true long-term. Also FWIW the announcement email and https://grand.central.org/csdb.html reference "grand.central.org", not "dl.central.org", although they also don't reference specific versions -- I don't know if dl is preferred over grand or vice-versa for our usecase.)
