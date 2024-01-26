From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlmi-auth: init at 1.0.1
Date: Fri, 26 Jan 2024 15:38:17 +0000
Message-ID: <283964.rc1467808281@nixpkgs.nixlore.dev>
In-Reply-To: <283964.patch.ce689654cf9b@nixpkgs.nixlore.dev>
References: <283964@nixpkgs.nixlore.dev> <283964.patch.ce689654cf9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283964#discussion_r1467808281
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlmi-auth/package.nix b/pkgs/by-name/tl/tlmi-auth/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-/juXQrb3MsQ6FxmrAa7E1f0vIMu1397tZ1pzLfr56M4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    cmake

Why do we need cmake here? It doesn't look like tlmi-auth uses it.
