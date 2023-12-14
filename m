From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Thu, 14 Dec 2023 10:34:55 +0000
Message-ID: <270997.rc1426539297@nixpkgs.nixlore.dev>
In-Reply-To: <270997.rc1426362122@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.rc1426362122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1426539297
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/4.5.2.nix b/pkgs/development/tools/build-managers/scons/4.5.2.nix
> @@ -1,16 +1,20 @@
> [...]
>    pname = "scons";
>    version = "4.5.2";
> -  src = fetchurl {
> -    url = "mirror://sourceforge/project/scons/scons/${version}/SCons-${version}.tar.gz";
> -    hash = "sha256-ziaqyV01CnmkGSGWsL6sPLJPTMq84BI+so0zcPV28HI=";
> +  src = fetchFromGitHub {
> +    owner = "Scons";
> +    repo = "scons";

What macro substitution would you suggest to `owner`?
