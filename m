From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Mon, 27 Nov 2023 16:09:38 +0000
Message-ID: <261704.rc1406403358@nixpkgs.nixlore.dev>
In-Reply-To: <261704.r1750818693@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.r1750818693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1406403358
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dublin-traceroute/default.nix b/pkgs/tools/networking/dublin-traceroute/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, jsoncpp, libtins, libpcap, openssl, nixosTests }:
> +
> +stdenv.mkDerivation {
> +  pname = "dublin-traceroute";
> +  version = "unstable-2023-04-12";

```suggestion
  version = "0.4.2-unstable-2023-04-12";
```
