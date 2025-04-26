From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzf-rs: init at 1.0.0
Date: Sat, 26 Apr 2025 18:12:53 +0000
Message-ID: <401638.rc2061529185@nixpkgs.nixlore.dev>
In-Reply-To: <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
References: <401638@nixpkgs.nixlore.dev> <401638.patch.6071c86c0081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401638#discussion_r2061529185
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tz/tzf-rs/package.nix b/pkgs/by-name/tz/tzf-rs/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "ringsaturn";
> +    repo = "tzf-rs";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-cYi8FsB1aR0h1HxqkdFlLwCLzRwVM9Ak1LtjHezCSe0=";
> +  };
> +
> +  cargoHash = "sha256-9bUQpEP+vc3xwWCicHpl+56OYz3huirSOA4yw1iaxaY=";
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
