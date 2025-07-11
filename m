From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: 3.15 -> 3.15.2
Date: Fri, 11 Jul 2025 18:13:35 +0000
Message-ID: <419743.rc2201474812@nixpkgs.nixlore.dev>
In-Reply-To: <419743.patch.536d3a238870@nixpkgs.nixlore.dev>
References: <419743@nixpkgs.nixlore.dev> <419743.patch.536d3a238870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419743#discussion_r2201474812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
> @@ -14,12 +14,12 @@
> [...]
> -  version = "3.15";
> +  version = "3.15.1";
>  
>    src = fetchurl {
>      name = "ocenaudio.deb";
>      url = "https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v${finalAttrs.version}";
> -    hash = "sha256-MZjgdCBE+3dG6Ov+wwDKa/0Y8XIihwM50Gc/cgEf2FQ=";
> +    hash = "sha256-kLEMLQwHvmBtP4OEMZUAvOaEI6aagBZBuYY00SUXISA=";

Seems like this URL is not stable :/

```
error: hash mismatch in fixed-output derivation '/nix/store/n7v8si2cvqy4iqgl2dv23yprwdajihpn-ocenaudio.deb.drv':
        likely URL: https://www.ocenaudio.com/downloads/index.php/ocenaudio_debian12.deb?version=v3.15.1
         specified: sha256-kLEMLQwHvmBtP4OEMZUAvOaEI6aagBZBuYY00SUXISA=
            got:    sha256-sAsa/stC+OF7g7fNQGRT5x0GO0YKzH/lOPzWIZA0YsY=
```
