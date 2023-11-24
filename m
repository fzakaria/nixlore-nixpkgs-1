From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Fri, 24 Nov 2023 23:33:29 +0000
Message-ID: <266868.rc1404676177@nixpkgs.nixlore.dev>
In-Reply-To: <266868.rc1403461312@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.rc1403461312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1404676177
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plasma-wayland-protocols/default.nix b/pkgs/development/libraries/plasma-wayland-protocols/default.nix
> @@ -7,11 +7,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-MZSIZ8mgRhPm3g0jrfy8Ws7N3vCzn5hrNF7GwZcnNv4=";
> +    hash = "sha256-swPknCuAMOTrxs8cMy2G9yAVTDjBvKW/jojkx7MsbAs=";
>    };
>  
>    nativeBuildInputs = [ extra-cmake-modules ];

I'll move it to the shared KDE helper infrastructure once that's merged.
