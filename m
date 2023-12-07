From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xstow: 1.1.0 -> 1.1.1
Date: Thu, 07 Dec 2023 13:25:20 +0000
Message-ID: <272377.rc1418962061@nixpkgs.nixlore.dev>
In-Reply-To: <272377.rc1417191032@nixpkgs.nixlore.dev>
References: <272377@nixpkgs.nixlore.dev> <272377.rc1417191032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272377#discussion_r1418962061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
> @@ -23,11 +32,11 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
>      description = "A replacement of GNU Stow written in C++";
> -    homepage = "https://xstow.sourceforge.net";
> +    homepage = "https://github.com/majorkingleo/xstow";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ nzbr ];
> +    broken = stdenv.isDarwin;

see https://hydra.nixos.org/job/nixpkgs/trunk/xstow.x86_64-darwin#tabs-status https://hydra.nixos.org/build/178229451 https://hydra.nixos.org/build/178229451/nixlog/2 

So, IDK, maybe fails to compile. Not sure.
