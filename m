From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onagre: wrap with x11 libraries
Date: Wed, 21 Feb 2024 11:38:57 +0000
Message-ID: <290409.rc1497374367@nixpkgs.nixlore.dev>
In-Reply-To: <290409.patch.a2b25216032f@nixpkgs.nixlore.dev>
References: <290409@nixpkgs.nixlore.dev> <290409.patch.a2b25216032f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290409#discussion_r1497374367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onagre/default.nix b/pkgs/applications/misc/onagre/default.nix
> @@ -5,6 +5,8 @@
>  , pkgconf
>  , freetype
>  , expat
> +, xorg

Do not use xorg indirection.

```suggestion
, libX11
, libXcursor
, libXi
, libXrandr
```
