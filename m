From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scons: use github instead of sourceforge
Date: Thu, 14 Dec 2023 07:55:44 +0000
Message-ID: <270997.rc1426361440@nixpkgs.nixlore.dev>
In-Reply-To: <270997.patch.2d13423feb19@nixpkgs.nixlore.dev>
References: <270997@nixpkgs.nixlore.dev> <270997.patch.2d13423feb19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270997#discussion_r1426361440
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scons/4.1.0.nix b/pkgs/development/tools/build-managers/scons/4.1.0.nix
> @@ -1,25 +1,32 @@
> [...]
>    pname = "scons";
>    version = "4.1.0";
> -  src = fetchurl {
> -    url = "mirror://sourceforge/scons/scons-${version}.tar.gz";
> -    hash = "sha256-ctKNdi4hJnh/Fz49WeCJI5+LL06e8xFNV/ELEgaYXYU=";
> +  src = fetchFromGitHub {
> +    owner = "Scons";
> +    repo = "scons";

```suggestion
    repo = pname;
```
