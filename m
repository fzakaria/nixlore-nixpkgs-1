From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: enable whatsapp module
Date: Sun, 05 Jan 2025 08:29:17 +0000
Message-ID: <370927.rc1903221281@nixpkgs.nixlore.dev>
In-Reply-To: <370927.patch.9308a1c1deb0@nixpkgs.nixlore.dev>
References: <370927@nixpkgs.nixlore.dev> <370927.patch.9308a1c1deb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370927#discussion_r1903221281
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
> @@ -24,16 +24,56 @@ stdenv.mkDerivation rec {
>      hash = "sha256-NrAU47GA7ZASJ7vCo1S8nyGBpfsZn4EBBqx2c4HKx7k=";
>    };
>  
> +  libcgowm = buildGoModule {
> +    pname = "nchat-wmchat-libcgowm";
> +    inherit version;
> +
> +    inherit src;

```suggestion
    inherit version src;
```
