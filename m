From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 17:13:26 +0000
Message-ID: <307880.rc1676861651@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676861651
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +  cmake,
> +  ninja,
> +  python3,
> +  zlib,
> +}:
> +
> +let
> +  # Apple’s LLVM fork uses its own versioning scheme.

What's the reason for needing Apple's fork?
