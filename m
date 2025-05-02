From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-seek: init at 0.1.0
Date: Fri, 02 May 2025 11:36:17 +0000
Message-ID: <403577.rc2071487055@nixpkgs.nixlore.dev>
In-Reply-To: <403577.patch.654aadff7246@nixpkgs.nixlore.dev>
References: <403577@nixpkgs.nixlore.dev> <403577.patch.654aadff7246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403577#discussion_r2071487055
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-seek/package.nix b/pkgs/by-name/ca/cargo-seek/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +

Please consider adding the `versionCheckHook` and a `passthru.updateScript`
