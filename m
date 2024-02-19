From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns2tcp: init at 0.5.2
Date: Mon, 19 Feb 2024 02:18:17 +0000
Message-ID: <288124.rc1493932854@nixpkgs.nixlore.dev>
In-Reply-To: <288124.patch.3fedc5e11961@nixpkgs.nixlore.dev>
References: <288124@nixpkgs.nixlore.dev> <288124.patch.3fedc5e11961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288124#discussion_r1493932854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dns2tcp/package.nix b/pkgs/by-name/dn/dns2tcp/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  configureFlags = lib.optionals (stdenv.hostPlatform.isAarch32 || stdenv.hostPlatform.isAarch64) [ "--build=arm" ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString [ "-fcommon" ];

```suggestion
```

delete all of this.
