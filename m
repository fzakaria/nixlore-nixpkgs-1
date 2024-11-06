From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Wed, 06 Nov 2024 20:02:49 +0000
Message-ID: <338769.rc1831640458@nixpkgs.nixlore.dev>
In-Reply-To: <338769.patch.f286fa79470c@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev> <338769.patch.f286fa79470c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#discussion_r1831640458
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    onnxruntime
> +    eigen
> +    yaml-cpp
> +    libunwind
> +    metis
> +    gmp
> +    python3
> +  ];

```suggestion
  ] ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
```
