From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lvm2: 2.03.23 -> 2.03.25
Date: Mon, 15 Jul 2024 08:54:45 +0000
Message-ID: <312314.rc1677505516@nixpkgs.nixlore.dev>
In-Reply-To: <312314.patch.0a4fb986558d@nixpkgs.nixlore.dev>
References: <312314@nixpkgs.nixlore.dev> <312314.patch.0a4fb986558d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312314#discussion_r1677505516
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -101,10 +101,6 @@ stdenv.mkDerivation rec {
>        multipath_tools = optionalTool enableMultipath multipath-tools;
>        vdo = optionalTool enableVDO vdo;
>      }))
> -    # Musl fix from Alpine
> -    ./fix-stdio-usage.patch

This is still needed.
