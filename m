From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcopydb: 0.15 -> 0.17
Date: Tue, 17 Jun 2025 19:16:13 +0000
Message-ID: <409233.rc2153005024@nixpkgs.nixlore.dev>
In-Reply-To: <409233.patch.8ba524587b83@nixpkgs.nixlore.dev>
References: <409233@nixpkgs.nixlore.dev> <409233.patch.8ba524587b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409233#discussion_r2153005024
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgcopydb/package.nix b/pkgs/by-name/pg/pgcopydb/package.nix
> @@ -37,6 +38,7 @@ clangStdenv.mkDerivation (finalAttrs: {
>        readline
>        sqlite
>        zlib
> +      boehmgc

Nit: can you keep it sorted please?
