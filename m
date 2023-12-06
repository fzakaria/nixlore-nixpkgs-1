From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorriso: update hash
Date: Wed, 06 Dec 2023 12:38:27 +0000
Message-ID: <272357.rc1417211402@nixpkgs.nixlore.dev>
In-Reply-To: <272357.patch.2c982e89c51d@nixpkgs.nixlore.dev>
References: <272357@nixpkgs.nixlore.dev> <272357.patch.2c982e89c51d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272357#discussion_r1417211402
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xorriso/package.nix b/pkgs/by-name/xo/xorriso/package.nix
> @@ -12,11 +12,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "xorriso";
> -  version = "1.5.7";
> +  version = "1.5.7-unstable-2023-11-21";
>  
>    src = fetchurl {
>      url = "https://www.gnu.org/software/xorriso/xorriso-${finalAttrs.version}.tar.gz";

This will fail.
Use a web archive link, like
```suggestion
    url = "https://web.archive.org/web/20231206123448/https://www.gnu.org/software/xorriso/xorriso-1.5.7.tar.gz";
```

(And, since I generated this link now, use `-unstable-2023-12-06` as suffix.
