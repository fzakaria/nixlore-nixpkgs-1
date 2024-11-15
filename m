From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koruri: init at 20210720
Date: Fri, 15 Nov 2024 02:08:28 +0000
Message-ID: <297950.rc1843100607@nixpkgs.nixlore.dev>
In-Reply-To: <297950.rc1536273637@nixpkgs.nixlore.dev>
References: <297950@nixpkgs.nixlore.dev> <297950.rc1536273637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297950#discussion_r1843100607
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koruri/package.nix b/pkgs/by-name/ko/koruri/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "Koruri";
> +    repo = "Koruri";
> +    rev = "6e173461858616f7b701b8e297b3e408ae224c7f";
> +    hash = "sha256-zL9UtT15mWvsXgGJqbTs6cOsQaoh/0AIAyQ5z7JpTXk=";
> +  };
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 *.ttf -t $out/share/fonts/${pname}

Resolved by: bf1428225f7955c5d26f3a54f9c7c154b18ce24a
Thank you for writing the reason.
