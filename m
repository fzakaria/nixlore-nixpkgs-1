From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Treewide: remove inactive maintainer viric
Date: Sun, 28 Jul 2024 14:27:27 +0000
Message-ID: <330232.rc1694258472@nixpkgs.nixlore.dev>
In-Reply-To: <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
References: <330232@nixpkgs.nixlore.dev> <330232.patch.9a624d10e33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330232#discussion_r1694258472
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fakeroot/default.nix b/pkgs/tools/system/fakeroot/default.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://salsa.debian.org/clint/fakeroot";
>      description = "Give a fake root environment through LD_PRELOAD";
>      license = lib.licenses.gpl2Plus;
> -    maintainers = with lib.maintainers; [viric];
> +    maintainers = with lib.maintainers; [ ];

```suggestion
    maintainers = [ ];
```
