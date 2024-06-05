From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Wed, 05 Jun 2024 11:51:28 +0000
Message-ID: <308317.rc1627606201@nixpkgs.nixlore.dev>
In-Reply-To: <308317@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1627606201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -32,6 +32,12 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = [
> +    # These have to be patches.

```suggestion
```
