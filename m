From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Thu, 12 Sep 2024 00:55:08 +0000
Message-ID: <341279.rc1755926935@nixpkgs.nixlore.dev>
In-Reply-To: <341279.r2299019795@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev> <341279.r2299019795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#discussion_r1755926935
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/klong/default.nix b/pkgs/development/interpreters/klong/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "klong";
> +  version = "20221212";
> +
> +  src = fetchurl {
> +    url = "https://t3x.org/klong/${name}${version}.tgz";
> +    sha256 = "sha256-2IuD3sanS4Rmq0CnBqWTJWx7SJdz2EMdn+8uKhBAC7c=";

```suggestion
    hash = "sha256-2IuD3sanS4Rmq0CnBqWTJWx7SJdz2EMdn+8uKhBAC7c=";
```
