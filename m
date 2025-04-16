From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Wed, 16 Apr 2025 21:33:18 +0000
Message-ID: <399271.rc2047792961@nixpkgs.nixlore.dev>
In-Reply-To: <399271.patch.7e3ae9893da1@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.patch.7e3ae9893da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2047792961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
> @@ -60,18 +72,18 @@ python3.pkgs.buildPythonApplication rec {
>      # For extra widgets support.

Looks like 3rd party libraries are now supported. We should look into what that requires and how it interacts with Nix's lack of FHS – what paths and environment files does it use to finding the catalogs?
