From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.16.2 -> 2.22.1
Date: Thu, 23 Jan 2025 22:24:58 +0000
Message-ID: <375481.rc1927761546@nixpkgs.nixlore.dev>
In-Reply-To: <375481.patch.622c03035d83@nixpkgs.nixlore.dev>
References: <375481@nixpkgs.nixlore.dev> <375481.patch.622c03035d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375481#discussion_r1927761546
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gede/default.nix b/pkgs/development/tools/misc/gede/default.nix
> @@ -1,31 +1,35 @@
> [...]
>  mkDerivation rec {
> -  pname = "gede";
> -  version = "2.18.3";
> -
> -  src = fetchurl {
> -    url = "http://gede.dexar.se/uploads/source/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-RUl60iPa4XSlUilpYKaYQbRmLqthKHAvYonnhufjPsE=";
> +  name = "gede";

```suggestion
  pname = "gede";
```
