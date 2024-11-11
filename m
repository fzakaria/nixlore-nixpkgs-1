From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Mon, 11 Nov 2024 03:22:59 +0000
Message-ID: <294103.rc1835908958@nixpkgs.nixlore.dev>
In-Reply-To: <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.patch.2dc5b3f3b60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1835908958
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "playit-agent";
> +    rev = "v${version}";
> +    hash = "sha256-zmiv007/am9KnxpauelNNrfdJuJSqmDspLKqP6pCjIs=";
> +  };
> +
> +  cargoHash = "sha256-HIwoPmxMvq3zlhzqSNKZVnWUxW9jE6c0lzztmSYpHzM=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

```suggestion
```

Such dependencies are no longer needed after darwin SDK rework.
