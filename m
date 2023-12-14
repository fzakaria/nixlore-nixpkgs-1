From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Thu, 14 Dec 2023 10:33:44 +0000
Message-ID: <270997.rc1426538003@nixpkgs.nixlore.dev>
In-Reply-To: <270997.rc1426360710@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.rc1426360710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1426538003
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/3.1.2.nix b/pkgs/development/tools/build-managers/scons/3.1.2.nix
> @@ -1,16 +1,25 @@
> [...]
>    pname = "scons";
>    version = "3.1.2";
> -  src = fetchurl {
> -    url = "mirror://sourceforge/scons/scons-${version}.tar.gz";
> -    hash = "sha256-eAHz9i9lRSjict94C+EMDpM36JdlC2Ldzunzn94T+Ps=";
> +  src = fetchFromGitHub {
> +    owner = "Scons";
> +    repo = "scons";

NO.
