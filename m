From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Sun, 03 May 2026 00:26:20 +0000
Message-ID: <293135.rc3177412765@nixpkgs.nixlore.dev>
In-Reply-To: <293135.rc3168923803@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.rc3168923803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r3177412765
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -17,6 +17,7 @@ let
>        zlib,
>        libuuid,
>        python3,
> +      python3Packages,

Changed, thanks!
