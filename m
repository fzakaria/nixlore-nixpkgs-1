From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfdump: init at 1.6
Date: Mon, 29 Jul 2024 13:09:28 +0000
Message-ID: <330782.rc1695199754@nixpkgs.nixlore.dev>
In-Reply-To: <330782.patch.8013e5e54f98@nixpkgs.nixlore.dev>
References: <330782@nixpkgs.nixlore.dev> <330782.patch.8013e5e54f98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330782#discussion_r1695199754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rf/rfdump/package.nix b/pkgs/by-name/rf/rfdump/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rfdump";
> +  version = "1.6";
> +
> +  src = fetchurl {
> +    url = "http://www.rfdump.org/dl/rfdump-${version}.tar.bz2";

```suggestion
    url = "https://www.rfdump.org/dl/rfdump-${version}.tar.bz2";
```
