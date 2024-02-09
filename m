From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add withWaylandClipboard argument
Date: Fri, 09 Feb 2024 05:25:35 +0000
Message-ID: <287307.rc1483876811@nixpkgs.nixlore.dev>
In-Reply-To: <287307.patch.00d6265f186d@nixpkgs.nixlore.dev>
References: <287307@nixpkgs.nixlore.dev> <287307.patch.00d6265f186d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287307#discussion_r1483876811
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -7,6 +7,8 @@
>  , qtsvg
>  , nix-update-script
>  , fetchpatch
> +, kguiaddons
> +, withWaylandClipboard ? false

Is there any reason we can't make it enabled by default? As mentioned in the flameshot issue, Arch had it [enabled by default](https://gitlab.archlinux.org/archlinux/packaging/packages/flameshot/-/blob/0c11b28c741ba7cdcc7af907f4b6fd6953e369dc/PKGBUILD#L26).
