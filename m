From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.24 -> 2.25
Date: Tue, 19 Nov 2024 21:33:44 +0000
Message-ID: <357155.rc1849084154@nixpkgs.nixlore.dev>
In-Reply-To: <357155.patch.a37d2451bc59@nixpkgs.nixlore.dev>
References: <357155@nixpkgs.nixlore.dev> <357155.patch.a37d2451bc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357155#discussion_r1849084154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
> @@ -42,27 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
>      lib.optional (!withInternalSqlite) "--disable-internal-sqlite"
>      ++ lib.optional withJson "--json";
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
