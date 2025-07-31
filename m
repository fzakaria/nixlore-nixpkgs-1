From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2 2.2.0 update
Date: Thu, 31 Jul 2025 11:59:49 +0000
Message-ID: <318618.rc2245181343@nixpkgs.nixlore.dev>
In-Reply-To: <318618.patch.1b8293b45bf9@nixpkgs.nixlore.dev>
References: <318618@nixpkgs.nixlore.dev> <318618.patch.1b8293b45bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318618#discussion_r2245181343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
> @@ -20,12 +20,11 @@ stdenv.mkDerivation rec {
> [...]
>      platforms = platforms.unix;
> -    license = licenses.mit;
> -
> -    # prioritize iperf3
> -    priority = 10;
> +    # broadcom license
> +    # https://sourceforge.net/p/iperf2/code/ci/master/tree/LICENSE
> +    #license = licenses.mit;

Setting no license sets IIRC free which is not right 😅
