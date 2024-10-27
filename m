From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 22:32:05 +0000
Message-ID: <333837.rc1818196628@nixpkgs.nixlore.dev>
In-Reply-To: <333837.rc1818186934@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.rc1818186934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818196628
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pkg-config,
> +  python3,
> +  rustPlatform,
> +  stdenv,
> +  xclip,
> +  xdg-utils,
> +  enablePlugins ? false,
> +}:

> Do you prefer the sections to have a comment (e.g., `nativeBuildInputs`) as well?

I tend to do so when I package things. Again, this is quite subjective.
