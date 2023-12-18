From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: init at 0.7.0
Date: Mon, 18 Dec 2023 14:55:41 +0000
Message-ID: <275057.rc1430251546@nixpkgs.nixlore.dev>
In-Reply-To: <275057.patch.05e00f63f7c6@nixpkgs.nixlore.dev>
References: <275057@nixpkgs.nixlore.dev> <275057.patch.05e00f63f7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275057#discussion_r1430251546
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "opa-wasm-0.1.0" = "sha256-GuOlUNGegdDieTvthk9SyfQSTeem7ArJTdiD1t7Ojd4=";
> +    };
> +  };
> +
> +  # Adopted from https://github.com/matrix-org/matrix-authentication-service/blob/main/Dockerfile
> +  postInstall = ''

The paths in rust codes might also need to be patched.
