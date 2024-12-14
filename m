From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] betterdisplaycli: init at v1.0.1
Date: Sat, 14 Dec 2024 10:01:15 +0000
Message-ID: <365137.rc1885007125@nixpkgs.nixlore.dev>
In-Reply-To: <365137.r2503770334@nixpkgs.nixlore.dev>
References: <365137@nixpkgs.nixlore.dev> <365137.r2503770334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365137#discussion_r1885007125
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betterdisplaycli/package.nix b/pkgs/by-name/be/betterdisplaycli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  buildInputs = [ swift ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp betterdisplaycli $out/bin

Nit
```suggestion
    install -Dm755 betterdisplaycli -t $out/bin
```
