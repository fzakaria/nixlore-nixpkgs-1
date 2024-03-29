From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: build gdk-pixbuf loader and thumbnailer
Date: Fri, 29 Mar 2024 14:13:56 +0000
Message-ID: <299988.rc1544561665@nixpkgs.nixlore.dev>
In-Reply-To: <299988.patch.319f05e7db9e@nixpkgs.nixlore.dev>
References: <299988@nixpkgs.nixlore.dev> <299988.patch.319f05e7db9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299988#discussion_r1544561665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
> @@ -8,15 +8,22 @@
> [...]
>  , asciidoc
>  , graphviz
>  , doxygen
>  , python3
>  }:
>  
> +let
> +  inherit (gdk-pixbuf) moduleDir;

```suggestion
```
since this is just used once, we can avoid this here
