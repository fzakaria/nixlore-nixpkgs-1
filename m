From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Tue, 23 Jul 2024 02:43:59 +0000
Message-ID: <321056.rc1687348644@nixpkgs.nixlore.dev>
In-Reply-To: <321056.rc1686512603@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.rc1686512603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1687348644
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  qt6,
> +  stdenv,
> +  taglib,
> +  vulkan-headers,
> +  vulkan-tools,
> +  # Configurable options
> +  qtVersion ? "6", # Can be 5 or 6
> +  sources ? callPackage ./sources.nix { },

done
