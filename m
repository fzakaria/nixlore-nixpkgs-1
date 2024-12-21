From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add missing dependencies
Date: Sat, 21 Dec 2024 10:09:12 +0000
Message-ID: <366250.rc1894596221@nixpkgs.nixlore.dev>
In-Reply-To: <366250.patch.b5f3b26810c2@nixpkgs.nixlore.dev>
References: <366250@nixpkgs.nixlore.dev> <366250.patch.b5f3b26810c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366250#discussion_r1894596221
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
> @@ -123,7 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
>            lsb-release
>            pciutils
>          ]
> -      }
> +      } \
> +      --prefix GDK_BACKEND : x11

```suggestion
      --prefix GDK_BACKEND : x11 \
      --set GTK_THEME Adwaita
```
