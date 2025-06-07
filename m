From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2hs: init at v4.1
Date: Sat, 07 Jun 2025 15:28:52 +0000
Message-ID: <412049.rc2133937533@nixpkgs.nixlore.dev>
In-Reply-To: <412049.rc2114093235@nixpkgs.nixlore.dev>
References: <412049@nixpkgs.nixlore.dev> <412049.rc2114093235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412049#discussion_r2133937533
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2hs/package.nix b/pkgs/by-name/d2/d2hs/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    spdlog
> +    argparse
> +    curl
> +  ];
> +  enableParallelBuilding = true;
> +  passthru.updateScript = nix-update-script { };
> +  installPhase = ''
> +    install -Dm755 ./d2hs $out/bin/d2hs

You need to do this
