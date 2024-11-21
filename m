From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Thu, 21 Nov 2024 18:19:05 +0000
Message-ID: <356622.rc1852644606@nixpkgs.nixlore.dev>
In-Reply-To: <356622.patch.f05b34d39c97@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev> <356622.patch.f05b34d39c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#discussion_r1852644606
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -1,28 +1,114 @@
> [...]
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [
>        toasteruwu
>        cholli
> +      paschoal
>      ];
>      mainProgram = "pyfa";
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

Remove if building from source
```suggestion
```
