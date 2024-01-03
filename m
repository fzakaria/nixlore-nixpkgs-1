From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Wed, 03 Jan 2024 18:36:52 +0000
Message-ID: <278225.rc1440791030@nixpkgs.nixlore.dev>
In-Reply-To: <278225.r1802868906@nixpkgs.nixlore.dev>
References: <278225@nixpkgs.nixlore.dev> <278225.r1802868906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278225#discussion_r1440791030
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/default.nix b/pkgs/data/fonts/fira-math/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-ICjL091NjAzxYIUg60dZlWqDpnkx17bY58MTUgGG41s=";
> +    name = "FiraMath-Regular.otf";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -D $src -t $out/share/fonts/opentype/

This produces an output like `$out/share/fonts/opentype/3sdrv9f777vgl8989s7n3f3knsd8vjpx-FiraMath-Regular.otf`, probably not what we want.
