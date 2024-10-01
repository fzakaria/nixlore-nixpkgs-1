From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.32.04 -> 6.32.06
Date: Tue, 01 Oct 2024 13:34:22 +0000
Message-ID: <345692.rc1782837134@nixpkgs.nixlore.dev>
In-Reply-To: <345692.patch.abf904bfc09e@nixpkgs.nixlore.dev>
References: <345692@nixpkgs.nixlore.dev> <345692.patch.abf904bfc09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345692#discussion_r1782837134
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -56,7 +56,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "root";
> -  version = "6.32.04";
> +  version = "6.32.06";

```
error: hash mismatch in fixed-output derivation '/nix/store/k1apb5rg6953jpk3hc2xivcbfvvmkqrf-root_v6.32.06.source.tar.gz.drv':
         specified: sha256-Ey8Saq59MO+8zX3NmRt62hiQrleYDvMAwWQh+dTQfqg=
            got:    sha256-P8Ay2T/oSN6lrbG0fY8KhieVIyk/7gqis81Sof+rckc=
```
you forgot to update the hash for src
