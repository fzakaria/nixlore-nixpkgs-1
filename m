From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: init at 124-unstable-2024-05-22
Date: Thu, 11 Jul 2024 19:36:19 +0000
Message-ID: <325871.rc1674566551@nixpkgs.nixlore.dev>
In-Reply-To: <325871.patch.e453c65ac93f@nixpkgs.nixlore.dev>
References: <325871@nixpkgs.nixlore.dev> <325871.patch.e453c65ac93f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325871#discussion_r1674566551
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "2D graphic library for drawing text, geometries and images";
> +    homepage = "https://skia.org/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fgaz ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
    pkgConfigModules = [  "skia" ];
```
