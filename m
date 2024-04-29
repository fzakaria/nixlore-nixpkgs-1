From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Mon, 29 Apr 2024 04:28:18 +0000
Message-ID: <306971.rc1582527238@nixpkgs.nixlore.dev>
In-Reply-To: <306971.rc1582070341@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev> <306971.rc1582070341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#discussion_r1582527238
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out
> +    export SRC=$(pwd)
> +
> +    cd $out
> +    cmake $SRC
> +
> +    cd $SRC
> +    make -j 32

I'm not sure anymore either. I'm not that skilled with packaging yet and I was just trying to get it to run at some point and this helped I guess. But it seems unnecessary now indeed. I'll clean it up :+1:
