From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Sun, 21 Apr 2024 15:08:16 +0000
Message-ID: <302269.rc1573806498@nixpkgs.nixlore.dev>
In-Reply-To: <302269.rc1573763966@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.rc1573763966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1573806498
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm755 srm $out/bin
> +    install -Dm755 sfill $out/bin
> +    install -Dm755 sswap $out/bin
> +    install -Dm755 sdmem $out/bin
> +    install -Dm755 sfill.1 $out/share/man/man1/sfill.1.gz
> +    install -Dm755 srm.1 $out/share/man/man1/srm.1.gz
> +    install -Dm755 smem.1 $out/share/man/man1/smem.1.gz
> +    install -Dm755 sswap.1 $out/share/man/man1/sswap.1.gz

It looks fine now even though I'm not exactly sure how :^) You're not adding the .gz ending explicitly anymore, I assume it gets added by the standard mkDerivation builder or something
