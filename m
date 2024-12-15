From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frr: 10.1 -> 10.2.1, libyang: 2.1.148 -> 3.4.2
Date: Sun, 15 Dec 2024 11:52:46 +0000
Message-ID: <365164.rc1885677437@nixpkgs.nixlore.dev>
In-Reply-To: <365164.patch.bb868d767431@nixpkgs.nixlore.dev>
References: <365164@nixpkgs.nixlore.dev> <365164.patch.bb868d767431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365164#discussion_r1885677437
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frr/package.nix b/pkgs/by-name/fr/frr/package.nix
> @@ -86,23 +85,15 @@ lib.warnIf (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "frr";
> -  version = "10.1";
> +  version = "10.2";

Fine, this could be merged together with https://github.com/NixOS/nixpkgs/pull/302815 (libyang-3 update).
