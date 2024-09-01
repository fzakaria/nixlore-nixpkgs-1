From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] (deprecated) stardrop: init at 1.2.1
Date: Sun, 01 Sep 2024 02:02:18 +0000
Message-ID: <338661.rc1739951343@nixpkgs.nixlore.dev>
In-Reply-To: <338661.patch.d449a5a46bc5@nixpkgs.nixlore.dev>
References: <338661@nixpkgs.nixlore.dev> <338661.patch.d449a5a46bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338661#discussion_r1739951343
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_7_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_7_0;
> +
> +  nugetDeps = ./deps.nix;
> +
> +  meta = {
> +    description = "Stardrop is an open-source, cross-platform mod manager for the game Stardew Valley";

```suggestion
    description = "Open-source, cross-platform mod manager for the game Stardew Valley";
```
