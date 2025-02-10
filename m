From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cramjam: 2.8.3 -> 2.9.1
Date: Mon, 10 Feb 2025 04:03:16 +0000
Message-ID: <378691.rc1948368888@nixpkgs.nixlore.dev>
In-Reply-To: <378691.patch.de2166b58599@nixpkgs.nixlore.dev>
References: <378691@nixpkgs.nixlore.dev> <378691.patch.de2166b58599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378691#discussion_r1948368888
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
> @@ -9,33 +9,46 @@
> [...]
> -    hash = "sha256-1KD5/oZjfdXav1ZByQoyyiDSzbmY4VJsSJg/FtUFdDE=";
> +    hash = "sha256-s+dKoZftI+aXcie1quAo/Xmlt1BQrzoCjwesDiaNABY=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src;
> -    hash = "sha256-Gpj/LUCx/ivYlmxNJnEZr8caEfV4OaQwEPNjz7vobsw=";
> +    name = "${pname}-${version}";

```suggestion
    inherit pname version;
```
