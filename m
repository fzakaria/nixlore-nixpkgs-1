From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: use cargo-tauri.hook, refactor
Date: Sat, 17 May 2025 02:29:08 +0000
Message-ID: <407062.rc2093841604@nixpkgs.nixlore.dev>
In-Reply-To: <407062.patch.bcf14f49a0e9@nixpkgs.nixlore.dev>
References: <407062@nixpkgs.nixlore.dev> <407062.patch.bcf14f49a0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407062#discussion_r2093841604
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -2,35 +2,52 @@
> [...]
> +  };
> +
>    env = {
>      OPENSSL_NO_VENDOR = 1;
>    };
>  
>    postPatch = ''
> +    # we disable the option to try to use verge-mihomo-alpha because currently we don't bundle it with the app

```suggestion
    # we disable the option to try to use verge-mihomo-alpha because we doesn't suppose that it will be updated by the program.
```

Let's make it clear that we shouldn't bundle it.
