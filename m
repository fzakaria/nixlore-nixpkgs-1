From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sat, 04 Jan 2025 00:35:42 +0000
Message-ID: <360651.rc1902252042@nixpkgs.nixlore.dev>
In-Reply-To: <360651.patch.d0c07d78d12b@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.patch.d0c07d78d12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1902252042
X-GitHub-Login: getchoo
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

```suggestion
    wrapGAppsHook4
```
Tauri v2 uses GTK4
