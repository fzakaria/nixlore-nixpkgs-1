From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: 2.8.2 -> 2.26.0
Date: Fri, 23 Aug 2024 23:58:46 +0000
Message-ID: <335627.rc1729617550@nixpkgs.nixlore.dev>
In-Reply-To: <335627.patch.29014765300b@nixpkgs.nixlore.dev>
References: <335627@nixpkgs.nixlore.dev> <335627.patch.29014765300b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335627#discussion_r1729617550
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -4,51 +4,68 @@
> [...]
>    };
>  
> +  pythonRelaxDeps = [ "defusedxml" ];
> +
>    nativeBuildInputs = [
>      copyDesktopItems
>      gobject-introspection
>      poetry-core

```suggestion
```
