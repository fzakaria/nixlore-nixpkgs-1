From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shairport-sync: enable additional features
Date: Wed, 06 Nov 2024 01:41:48 +0000
Message-ID: <353219.rc1830285156@nixpkgs.nixlore.dev>
In-Reply-To: <353219.patch.5e09c0ef0d10@nixpkgs.nixlore.dev>
References: <353219@nixpkgs.nixlore.dev> <353219.patch.5e09c0ef0d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353219#discussion_r1830285156
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alac/package.nix b/pkgs/by-name/al/alac/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "1832544d27d01335d823d639b176d1cae25ecfd4";
> +    hash = "sha256-xRWDeqyJ/BEaSWVlDXgaKIKJuBwM8kJDIATVTVaMn2k=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +  ];
> +

```suggestion

  # error: 'TARGET_OS_MAC' is not defined, evaluates to 0
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DTARGET_OS_MAC";

```

Tested on aarch64-darwin
