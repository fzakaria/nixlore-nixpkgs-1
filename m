From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Tue, 09 Jan 2024 01:19:22 +0000
Message-ID: <278498.rc1445530671@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1445530671
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mv "BCV Icon.ico" bytecode-viewer.ico
> +    icotool -x bytecode-viewer.ico
> +
> +    for size in 16 32 48
> +    do
> +      install -Dm644 bytecode-viewer_*_$size\x$size\x32.png $out/share/icons/hicolor/$size\x$size/apps/bytecode-viewer.png
> +    done
> +

```suggestion

    mkdir $out/bin
```
