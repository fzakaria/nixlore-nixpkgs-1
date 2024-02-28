From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlang: 0.4.0 -> 0.4.1
Date: Wed, 28 Feb 2024 02:07:16 +0000
Message-ID: <291962.rc1505240037@nixpkgs.nixlore.dev>
In-Reply-To: <291962.patch.398afcb01f39@nixpkgs.nixlore.dev>
References: <291962@nixpkgs.nixlore.dev> <291962.patch.398afcb01f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291962#discussion_r1505240037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlang/package.nix b/pkgs/by-name/hy/hyprlang/package.nix
> @@ -7,13 +7,13 @@
> [...]
>      owner = "hyprwm";
>      repo = "hyprlang";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-nW3Zrhh9RJcMTvOcXAaKADnJM/g6tDf3121lJtTHnYo=";
> +    hash = "sha256-upV2PWOoQ5hKbeuMwiJ4RJUa1JDVqzxdr5LL7YJJ/f4=";
>    };
>  
>    nativeBuildInputs = [cmake];

```suggestion
  nativeBuildInputs = [ cmake ];
```

the same on outputs below
