From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Tue, 14 Jan 2025 19:11:17 +0000
Message-ID: <366190.rc1915466220@nixpkgs.nixlore.dev>
In-Reply-To: <366190.patch.eb58cf834704@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.patch.eb58cf834704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1915466220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bird3/package.nix b/pkgs/by-name/bi/bird3/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bird";
> +  version = "3.0.1";
> +
> +  src = fetchurl {
> +    url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";

```suggestion
    url = "ftp://bird.network.cz/pub/bird/bird-${version}.tar.gz";
```
