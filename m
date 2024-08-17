From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Sat, 17 Aug 2024 13:32:32 +0000
Message-ID: <265771.rc1720777617@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1720775273@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1720775273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1720777617
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,160 @@
> [...]
>      license = lib.licenses.gpl3Only;
>      mainProgram = "dorion";
> -    maintainers = [ ];
> -    platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ nyanbinary ];
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];

done :3 x2
