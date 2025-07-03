From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonkdl: init at 1.0.0
Date: Thu, 03 Jul 2025 13:06:47 +0000
Message-ID: <421988.rc2182740527@nixpkgs.nixlore.dev>
In-Reply-To: <421988.patch.1f73ec293411@nixpkgs.nixlore.dev>
References: <421988@nixpkgs.nixlore.dev> <421988.patch.1f73ec293411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421988#discussion_r2182740527
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonkdl/package.nix b/pkgs/by-name/js/jsonkdl/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoHash = "sha256-9dHS41ZyI9vna0w8N6/PXsmObKPHUi25JPFLsEaxG/A=";
> +
> +  meta = {
> +    description = "JSON to KDL converter";
> +    homepage = "https://github.com/joshprk/jsonkdl";
> +    changelog = "https://github.com/joshprk/jsonkdl/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.all;

```suggestion
```
