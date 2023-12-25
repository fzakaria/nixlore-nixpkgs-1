From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Mon, 25 Dec 2023 08:24:07 +0000
Message-ID: <276662.rc1436011716@nixpkgs.nixlore.dev>
In-Reply-To: <276662@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1436011716
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blivet-gui/default.nix b/pkgs/tools/misc/blivet-gui/default.nix
> @@ -0,0 +1,62 @@
> +# Notes for using this package outside of NixOS:
> +# 1. --pure cannot be used (as pkexec will be used from the path,
> +#    and we can't use nixpkgs polkit due to lack of setuid bit)
> +# 2. You must prefix the blivet-gui command with "SHELL=/bin/bash"
> +#    (otherwise your system polkit will reject the SHEL Lfrom nixpkgs).

RFC, is there a better way?
