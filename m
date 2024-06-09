From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syshud: init at 0-unstable-2024-06-20
Date: Sun, 09 Jun 2024 05:57:58 +0000
Message-ID: <318440.rc1632174740@nixpkgs.nixlore.dev>
In-Reply-To: <318440.r2106073870@nixpkgs.nixlore.dev>
References: <318440@nixpkgs.nixlore.dev> <318440.r2106073870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318440#discussion_r1632174740
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysvol/package.nix b/pkgs/by-name/sy/sysvol/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = "56d7dcda4b246e71b2c6d29cbb2315bddf446032";
> +    hash = "sha256-WOcy2R0El1vl57Zimb7Hoh9XYTnH/zJS1n+gcaTU4V8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-fail 'pkg-config' ''${PKG_CONFIG}
> +  '';

Replacing `pkg-config` with `${PKG_CONFIG}` is uneeded
```suggestion
```
