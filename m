From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xremap: init at 0.8.14
Date: Fri, 29 Nov 2024 09:07:03 +0000
Message-ID: <283278.rc1863191332@nixpkgs.nixlore.dev>
In-Reply-To: <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
References: <283278@nixpkgs.nixlore.dev> <283278.patch.93c0e9cd511e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283278#discussion_r1863191332
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  cargoHash = "sha256-ABzt8PMsas9+NRvpgtZlsoYjjvwpU8f6lqhceHxq91M=";
> +
> +  cargoBuildFlags =
> +    lib.optional gnomeSupport "--features gnome"
> +    ++ lib.optional kdeSupport "--features kde"
> +    ++ lib.optional wlrootsSupport "--features wlroots"
> +    ++ lib.optional x11Support "--features x11";

https://nixos.org/manual/nixpkgs/unstable/#cargo-features
