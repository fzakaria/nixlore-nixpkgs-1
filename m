From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: 0.12.0 -> 0.13.0
Date: Mon, 03 Mar 2025 00:59:56 +0000
Message-ID: <383947.rc1976769590@nixpkgs.nixlore.dev>
In-Reply-To: <383947.patch.e34e319d39c7@nixpkgs.nixlore.dev>
References: <383947@nixpkgs.nixlore.dev> <383947.patch.e34e319d39c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383947#discussion_r1976769590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
> @@ -8,27 +8,29 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-AarFH0D0ApZ+i6qtKy7zM2iwg/QeYoLwOHbg+d6Q78k=";
> +    hash = "sha256-eWeEbwIm+PC0XHmvV3xZqUIcA01arnalbGFtPTUP9tg=";
>      # only needed for vatch, which contains test data
>      fetchSubmodules = true;
>    };
>  
>    cargoLock = {

Please set `useFetchCargoVendor = true` instead.
