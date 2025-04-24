From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Thu, 24 Apr 2025 03:31:21 +0000
Message-ID: <401250.rc2057384585@nixpkgs.nixlore.dev>
In-Reply-To: <401250.patch.d15765c0e91d@nixpkgs.nixlore.dev>
References: <401250@nixpkgs.nixlore.dev> <401250.patch.d15765c0e91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250#discussion_r2057384585
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -28,6 +29,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      hash = "sha256-9qABZTDI3D+m6Tn3I2Zz4qEWEC6pcCZEOpSvLCnbt04=";
> +    })
> +  ];
> +
> +  patchPhase = ''
> +    pushd ..
> +    patchPhase
> +    popd

haha nice :)
