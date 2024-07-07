From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlib: init at 3.1.6
Date: Sun, 07 Jul 2024 13:32:49 +0000
Message-ID: <323958.rc1667695771@nixpkgs.nixlore.dev>
In-Reply-To: <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
References: <323958@nixpkgs.nixlore.dev> <323958.patch.d4c29687cbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323958#discussion_r1667695771
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +          url = "https://github.com/Future-Scholars/${pname}/releases/download/release-electron-${version}/Paperlib_${version}.dmg";
> +          hash = "sha256-d9vEFx59K15PO7DJYJQ2fjiagqa8oJLtoawILDF9IKc=";
> +        };
> +        x86_64-linux = {
> +          url = "https://github.com/Future-Scholars/${pname}/releases/download/release-electron-${version}/Paperlib_${version}.AppImage";
> +          hash = "sha256-2xbn9UWlcf37n9jZdZKyyevzsag6SW9YuQH/bYCRmLQ=";
> +

Nit formatting: (removing empty lines)

```suggestion
          url = "https://github.com/Future-Scholars/${pname}/releases/download/release-electron-${version}/Paperlib_${version}.dmg";
          hash = "sha256-d9vEFx59K15PO7DJYJQ2fjiagqa8oJLtoawILDF9IKc=";
        };
        x86_64-linux = {
          url = "https://github.com/Future-Scholars/${pname}/releases/download/release-electron-${version}/Paperlib_${version}.AppImage";
          hash = "sha256-2xbn9UWlcf37n9jZdZKyyevzsag6SW9YuQH/bYCRmLQ=";
```
