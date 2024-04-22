From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: use system jemalloc
Date: Mon, 22 Apr 2024 13:29:46 +0000
Message-ID: <305996.rc1574762620@nixpkgs.nixlore.dev>
In-Reply-To: <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
References: <305996@nixpkgs.nixlore.dev> <305996.patch.ee9b29d17f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305996#discussion_r1574762620
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -37,13 +38,13 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  passthru.updateScript = nix-update-script {};
>  
>    meta = {
>      description = "Blazing fast terminal file manager written in Rust, based on async I/O";
>      homepage = "https://github.com/sxyazi/yazi";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ xyenon matthiasbeyer ];
> +    maintainers = with lib.maintainers; [xyenon matthiasbeyer];

This has nothing to do with the actual change.
