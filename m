From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 01:31:29 +0000
Message-ID: <296321.rc1527394276@nixpkgs.nixlore.dev>
In-Reply-To: <296321.patch.b55261221775@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev> <296321.patch.b55261221775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#discussion_r1527394276
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/CoreSymbolication/default.nix b/pkgs/os-specific/darwin/CoreSymbolication/default.nix
> @@ -12,15 +18,31 @@ stdenv.mkDerivation {
> [...]
>      (fetchpatch {
> -      url = "https://github.com/boltzmannrain/CoreSymbolication/commit/1c26cc93f260bda9230a93e91585284e80aa231f.patch";
> -      hash = "sha256-d/ieDEnvZ9kVOjBVUdJzGmdvC1AF3Jk4fbwp04Q6l/I=";
> +      url = "https://github.com/matthewbauer/CoreSymbolication/pull/2/commits/ae7ac6a7043dbae8e63d6ce5e63dfaf02b5977fe.patch";
> +      hash = "sha256-IuXGMsaR1LIGs+BpDU1b4YlznKm9VhK5DQ+Dthtb1mI=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/matthewbauer/CoreSymbolication/pull/2/commits/6531da946949a94643e6d8424236174ae64fe0ca.patch";

```suggestion
      url = "https://github.com/matthewbauer/CoreSymbolication/commit/6531da946949a94643e6d8424236174ae64fe0ca.patch";
```
