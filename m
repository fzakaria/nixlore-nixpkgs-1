From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: build binaries also when linking statically
Date: Thu, 10 Jul 2025 17:09:12 +0000
Message-ID: <422888.rc2198268207@nixpkgs.nixlore.dev>
In-Reply-To: <422888.rc2189345563@nixpkgs.nixlore.dev>
References: <422888@nixpkgs.nixlore.dev> <422888.rc2189345563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422888#discussion_r2198268207
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -14,9 +14,6 @@
>    udevSupport ? !stdenv.hostPlatform.isStatic,
>    udev,
>    udevCheckHook,
> -  onlyLib ? stdenv.hostPlatform.isStatic,

Lets just assume nobody uses this and if they do, we can always restore it.
