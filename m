From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 15 Apr 2024 21:58:00 +0000
Message-ID: <302269.rc1566482475@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1566482475
X-GitHub-Login: viraptor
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

Those files are not actually gzipped, are they?
