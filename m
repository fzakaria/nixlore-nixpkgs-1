From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-tauri.hook: use finalPackage as cargo-tauri
Date: Wed, 23 Oct 2024 19:51:41 +0000
Message-ID: <350002.rc1813444118@nixpkgs.nixlore.dev>
In-Reply-To: <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
References: <350002@nixpkgs.nixlore.dev> <350002.patch.0bf661a12910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350002#discussion_r1813444118
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
> @@ -12,63 +12,70 @@
> [...]
> +      );
>  
> -    tests = {
> -      setupHooks = callPackage ./test-app.nix { };
> +    meta = {
> +      description = "Build smaller, faster, and more secure desktop applications with a web frontend";
> +      homepage = "https://tauri.app/";
> +      changelog = "https://github.com/tauri-apps/tauri/releases/tag/tauri-v${version}";

```suggestion
```
