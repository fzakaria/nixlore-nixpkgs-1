From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: unstable-2023-09-30 -> unstable-2023-12-04
Date: Wed, 13 Dec 2023 02:07:10 +0000
Message-ID: <273855.rc1424766831@nixpkgs.nixlore.dev>
In-Reply-To: <273855.patch.68004a3c9d2c@nixpkgs.nixlore.dev>
References: <273855@nixpkgs.nixlore.dev> <273855.patch.68004a3c9d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273855#discussion_r1424766831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -25,13 +25,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "duckstation";
> -  version = "unstable-2023-09-30";
> +  version = "0.1-6045";

Use unstable-YYYY-MM-DD format.
