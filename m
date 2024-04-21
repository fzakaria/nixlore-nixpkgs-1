From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Sun, 21 Apr 2024 13:33:42 +0000
Message-ID: <302269.rc1573754834@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1566482475@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1566482475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1573754834
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 srm $out/bin
> +    install -Dm755 sfill $out/bin
> +    install -Dm755 sswap $out/bin
> +    install -Dm755 sdmem $out/bin
> +    install -Dm755 sfill.1 $out/share/man/man1/sfill.1.gz

yes they are
