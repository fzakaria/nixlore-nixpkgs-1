From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-cpp: 1.1.0 -> 1.3.0, reformat, finalAttrs, fix pkgsStatic
Date: Mon, 09 Dec 2024 04:29:52 +0000
Message-ID: <363342.rc1875328622@nixpkgs.nixlore.dev>
In-Reply-To: <363342.rc1875200094@nixpkgs.nixlore.dev>
References: <363342@nixpkgs.nixlore.dev> <363342.rc1875200094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363342#discussion_r1875328622
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-cpp/package.nix b/pkgs/by-name/pr/prometheus-cpp/package.nix
> @@ -41,11 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ];
>  
> -  postInstall = ''
> -    mkdir -p $dev/lib/pkgconfig
> -    substituteAll ${./prometheus-cpp.pc.in} $dev/lib/pkgconfig/prometheus-cpp.pc

That slipped my mind. Thanks for the catch!
