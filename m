From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package Bitwarden desktop for macOS
Date: Thu, 11 Apr 2024 23:02:26 +0000
Message-ID: <303417.rc1561838552@nixpkgs.nixlore.dev>
In-Reply-To: <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
References: <303417@nixpkgs.nixlore.dev> <303417.patch.64e192d0ea23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303417#discussion_r1561838552
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/darwin.nix b/pkgs/by-name/bi/bitwarden-desktop/darwin.nix
> @@ -0,0 +1,25 @@
> +{ pname, meta, fetchurl, undmg, stdenv, ... }:

Prefer formatting new files with nixfmt-rfc-style to avoid unnecessary churn later when treewide format happens.
