From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greetd: 0.9.0 -> 0.10.0
Date: Fri, 17 May 2024 16:13:21 +0000
Message-ID: <312468.rc1605254291@nixpkgs.nixlore.dev>
In-Reply-To: <312468.rc1605250349@nixpkgs.nixlore.dev>
References: <312468@nixpkgs.nixlore.dev> <312468.rc1605250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312468#discussion_r1605254291
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
> @@ -8,13 +8,13 @@
> [...]
>      owner = "~kennylevinsen";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-w68iKabVVIHB+ujCd5q+L4T6+Tfqedou3wXOuMGi6aw=";
> +    sha256 = "sha256-QFxE5c4XDOBa3rKpUFur6xOG+5m0NSCOWo7960ZWEow=";
>    };
>  
>    cargoHash = "sha256-vn1ih4YXsltR1zdy7BzS3CSJO9Uewx/654lRTSkWV0k=";

It does

```
error: hash mismatch in fixed-output derivation '/nix/store/5fci6drfrdpby4gd48chdbxp5159f66w-greetd-0.10.0-vendor.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-w7V5ZBFy5MIEQKOPPgsc7XnrXsF5rEDNzUKeLPPy4P4=
```
