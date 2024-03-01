From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decent-sampler: 1.9.4 -> 1.10.0
Date: Fri, 01 Mar 2024 08:35:02 +0000
Message-ID: <291377.rc1508656219@nixpkgs.nixlore.dev>
In-Reply-To: <291377.rc1501968833@nixpkgs.nixlore.dev>
References: <291377@nixpkgs.nixlore.dev> <291377.rc1501968833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291377#discussion_r1508656219
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -10,22 +12,40 @@
> [...]
> -
>        url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
> -      hash = "sha256-lTp/mukCwLNyeTcBT68eqa7aD0o11Bylbd93A5VCILU=";
> +      hash = "sha256-KYCf/F2/ziuXDHim4FPZQBARiSywvQDJBzKbHua+3SM=";
> +    };
> +
> +    icon = fetchurl {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/decent-sampler.png?h=decent-sampler-bin";

> This file doesn't display on my machine; I just see a black square. Also, is this not fetchable from elsewhere (rather than from the AUR package, which is maintained by an unknown 3rd party and might disappear)?

I've replaced the icon with another one. Should be more visible and hosted on internet archive.
