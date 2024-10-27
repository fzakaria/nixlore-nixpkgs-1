From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 22:27:09 +0000
Message-ID: <333837.rc1818195800@nixpkgs.nixlore.dev>
In-Reply-To: <333837.rc1818186934@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.rc1818186934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818195800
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

I personally prefer when the sections are separated, but you are free to ignore this suggestion. This is more subjective.
