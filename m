From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binsider: init at 0.1.0
Date: Mon, 16 Sep 2024 13:03:38 +0000
Message-ID: <341193.rc1761108284@nixpkgs.nixlore.dev>
In-Reply-To: <341193.patch.864ea663407b@nixpkgs.nixlore.dev>
References: <341193@nixpkgs.nixlore.dev> <341193.patch.864ea663407b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341193#discussion_r1761108284
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binsider/package.nix b/pkgs/by-name/bi/binsider/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    homepage = "https://github.com/orhun/binsider";
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];
> +    maintainers = with maintainers; [ samueltardieu ];
> +    mainProgram = "binsider";
> +    broken = stdenv.isDarwin || stdenv.isAarch64;

For my own information, is it better to set `meta.platforms` accordingly or `meta.broken` ?
