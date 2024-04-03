From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: 1.4.3 -> 1.5-unstable-2024-02-11
Date: Wed, 03 Apr 2024 09:29:10 +0000
Message-ID: <300353.rc1549336665@nixpkgs.nixlore.dev>
In-Reply-To: <300353.patch.57f9cc103f1e@nixpkgs.nixlore.dev>
References: <300353@nixpkgs.nixlore.dev> <300353.patch.57f9cc103f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300353#discussion_r1549336665
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ptouch-print/default.nix b/pkgs/misc/ptouch-print/default.nix
> @@ -1,33 +1,49 @@
> [...]
> +    git
> +    pkg-config
>    ];
>  
>    buildInputs = [
>      gd
> +    gettext
>      libusb1

cmake complains abotu some libraries it can't find; these complaints can be mitigated by passing along `libjpeg libpng zlib`
