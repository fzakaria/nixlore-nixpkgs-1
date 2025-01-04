From: "tengkuizdihar" <tengkuizdihar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sat, 04 Jan 2025 03:41:18 +0000
Message-ID: <360651.rc1902278551@nixpkgs.nixlore.dev>
In-Reply-To: <360651.rc1902252042@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.rc1902252042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1902278551
X-GitHub-Login: tengkuizdihar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -1,127 +1,70 @@
> [...]
>  
>    nativeBuildInputs = [
> -    cmake
> +    cargo-tauri.hook
> +    nodejs
>      pkg-config
> -    cargo-tauri_1
>      wrapGAppsHook3

done and tested locally
