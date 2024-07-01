From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasmusic-toolbar: init at 1.2.1
Date: Mon, 01 Jul 2024 16:51:35 +0000
Message-ID: <319671.rc1661315418@nixpkgs.nixlore.dev>
In-Reply-To: <319671.rc1660308151@nixpkgs.nixlore.dev>
References: <319671@nixpkgs.nixlore.dev> <319671.rc1660308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319671#discussion_r1661315418
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasmusic-toolbar/package.nix b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yc6hUi5tICpG3SacYnWVApYQXPN4Yrw6+BFd9ghlqxA=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/plasma/plasmoids/plasmusic-toolbar
> +    cp -r $src/src/* $out/share/plasma/plasmoids/plasmusic-toolbar

I completely forgot about it
