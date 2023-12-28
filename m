From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Thu, 28 Dec 2023 18:05:23 +0000
Message-ID: <276662.rc1437813944@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1437811219@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1437811219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1437813944
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    bytesize
> +    pyudev
> +    dbus-python
> +    util-linux
> +    kmod
> +    libndctl
> +    nvme-cli
> +    pkgs.systemd

It's needed for `udevadm`. Don't we have to propagate it in `blivet` so that it will be in `blivet-gui`'s `PATH`?
