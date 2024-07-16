From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Tue, 16 Jul 2024 04:17:10 +0000
Message-ID: <323958.rc1678733441@nixpkgs.nixlore.dev>
In-Reply-To: <323958.r2179177535@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.r2179177535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1678733441
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib-bin/package.nix b/pkgs/by-name/pa/paperlib-bin/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    fetchurl
> +      {
> +        x86_64-darwin = {
> +          url = "https://github.com/Future-Scholars/${pname}/releases/download/release-electron-${version}/Paperlib_${version}.dmg";
> +          hash = "sha256-d9vEFx59K15PO7DJYJQ2fjiagqa8oJLtoawILDF9IKc=";
> +        };
> +        x86_64-linux = {
> +          url = "https://github.com/Future-Scholars/${pname}/releases/download/release-electron-${version}/Paperlib_${version}.AppImage";

```suggestion
          url = "https://github.com/Future-Scholars/paperlib/releases/download/release-electron-${version}/Paperlib_${version}.AppImage";
```
