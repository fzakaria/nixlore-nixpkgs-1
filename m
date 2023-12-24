From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.11.2 -> 0.12.0
Date: Sun, 24 Dec 2023 21:17:53 +0000
Message-ID: <276454.rc1435880204@nixpkgs.nixlore.dev>
In-Reply-To: <276454.rc1435857123@nixpkgs.nixlore.dev>
References: <276454@nixpkgs.nixlore.dev> <276454.rc1435857123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276454#discussion_r1435880204
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -25,25 +25,25 @@
> [...]
>      let
>        repo = fetchFromGitHub {
>          owner = "rust-skia";
>          repo = "skia";
>          # see rust-skia:skia-bindings/Cargo.toml#package.metadata skia
> -        rev = "m113-0.61.8";
> -        sha256 = "sha256-xGfkc1JLBGQW4WcblFyluZ2paEuisCVPNDU4Rfkv3BE=";
> +        rev = "m113-0.67.3";

You're correct! I'll adjust it.
