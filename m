From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom2: init at 4.0.0
Date: Fri, 02 Feb 2024 21:27:02 +0000
Message-ID: <279599.rc1476748601@nixpkgs.nixlore.dev>
In-Reply-To: <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
References: <279599@nixpkgs.nixlore.dev> <279599.patch.07dfda42f678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279599#discussion_r1476748601
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugdom2/package.nix b/pkgs/by-name/bu/bugdom2/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    SDL2
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share/Bugdom2"
> +    mv Data ReadMe.txt "$out/share/Bugdom2/"

`ReadMe.txt` should go to `$out/share/doc/bugdom2-${version}`
