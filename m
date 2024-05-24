From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Fri, 24 May 2024 06:38:09 +0000
Message-ID: <314116.rc1612920120@nixpkgs.nixlore.dev>
In-Reply-To: <314116.patch.0f463229ec19@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev> <314116.patch.0f463229ec19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#discussion_r1612920120
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-play-none/package.nix b/pkgs/by-name/st/steam-play-none/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0-unstable-2022-12-15";
> +  src = fetchFromGitHub {
> +    repo = finalAttrs.name;
> +    owner = "Scrumplex";
> +    rev = "42e38706eb37fdaaedbe9951d59ef44148fcacbf";
> +    hash = "sha256-sSHLrB5TlGMKpztTnbh5oIOhcrRd+ke2OUUbiQUqoh0=";
> +  };
> +  outputs = [ "out" "steamcompattool" ];

```suggestion
  };
  buildInputs = [ bash ];
  strictDeps = true;
  outputs = [ "out" "steamcompattool" ];
```
