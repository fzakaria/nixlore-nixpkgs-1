From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: 10.1 -> 10.2.1, libyang: 2.1.148 -> 3.4.2
Date: Wed, 18 Dec 2024 18:33:54 +0000
Message-ID: <365164.rc1890674619@nixpkgs.nixlore.dev>
In-Reply-To: <365164.rc1885677208@nixpkgs.nixlore.dev>
References: <365164@nixpkgs.nixlore.dev> <365164.rc1885677208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365164#discussion_r1890674619
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -86,23 +85,15 @@ lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
> [...]
>      rev = "${finalAttrs.pname}-${finalAttrs.version}";
> -    hash = "sha256-pmFdxL8QpyXvpX2YiSOZ+KIoNaj1OOH6/qnVAWZLE9s=";
> +    hash = "sha256-X0pyV7pvFcSyrBM2c3wQyBfGoZBtTBB31zIJoyBKEsY=";
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      name = "CVE-2024-44070.patch";

10.2 has the patch https://github.com/FRRouting/frr/commit/3d56a1b4387c759b2c943e41d312ae0e6a7160b9

This specific commit is not present because it was backported to older versions.
