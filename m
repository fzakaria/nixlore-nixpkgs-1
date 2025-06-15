From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dsf2flac: fix build, clean up & unstable-2021-07-31 -> unstable-2025-01-31
Date: Sun, 15 Jun 2025 12:39:53 +0000
Message-ID: <414926.rc2147826008@nixpkgs.nixlore.dev>
In-Reply-To: <414926.rc2147820911@nixpkgs.nixlore.dev>
References: <414926@nixpkgs.nixlore.dev> <414926.rc2147820911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414926#discussion_r2147826008
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsf2flac/package.nix b/pkgs/by-name/ds/dsf2flac/package.nix
> @@ -13,13 +13,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "dsf2flac";
> -  version = "unstable-2021-07-31";
> +  version = "unstable-2025-01-31";

Will this cause any breaking changes?
