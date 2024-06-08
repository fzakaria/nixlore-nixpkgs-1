From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wondershaper: init at unstable-2021-10-15
Date: Sat, 08 Jun 2024 01:52:54 +0000
Message-ID: <289389.rc1631815247@nixpkgs.nixlore.dev>
In-Reply-To: <289389.patch.235896fe6b9f@nixpkgs.nixlore.dev>
References: <289389@nixpkgs.nixlore.dev> <289389.patch.235896fe6b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289389#discussion_r1631815247
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wondershaper/package.nix b/pkgs/by-name/wo/wondershaper/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "wondershaper";
> +    rev = "98792b55c2ebf4ab4cafffb0780e0c4185fdc03d";
> +    hash = "sha256-kt5f1dA3fSR5Xsuvh6ZvcY/SFeac8P9MAlwSAJ586W0=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src/wondershaper $out/bin

Please wrap it with `iproute2` and `kmod`
