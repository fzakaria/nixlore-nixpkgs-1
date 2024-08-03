From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Sat, 03 Aug 2024 16:58:58 +0000
Message-ID: <296637.rc1702847553@nixpkgs.nixlore.dev>
In-Reply-To: <296637.patch.7daea2ac5db7@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.patch.7daea2ac5db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1702847553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmr-btc-swap/package.nix b/pkgs/by-name/xm/xmr-btc-swap/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  env.VERGEN_GIT_DESCRIBE = version;
> +
> +  doCheck = false; # The test requires docker and network
> +
> +  meta = with lib; {
> +    description = "Bitcoin–Monero Cross-chain Atomic Swap";
> +    homepage = "https://github.com/comit-network/xmr-btc-swap";
> +    license = with licenses; [ gpl3Only ];

```suggestion
    license = with licenses; [ gpl3Only ];
    platforms = [ "x86_64-linux" ];
```
that package has the same error https://logs.ofborg.org/?key=nixos/nixpkgs.296637&attempt_id=5fdbed9e-89f8-4a8c-991c-74e64575dcb5
