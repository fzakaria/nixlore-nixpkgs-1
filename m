From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dewduct: init at 0.2.3
Date: Sun, 17 Nov 2024 17:33:00 +0000
Message-ID: <317265.rc1845545567@nixpkgs.nixlore.dev>
In-Reply-To: <317265.patch.230ea80a39ae@nixpkgs.nixlore.dev>
References: <317265@nixpkgs.nixlore.dev> <317265.patch.230ea80a39ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317265#discussion_r1845545567
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dewduct/package.nix b/pkgs/by-name/de/dewduct/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +, pkg-config
> +, rustc
> +, rustPlatform
> +, stdenv
> +, wrapGAppsHook4
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Why not use the Rust package builder?
