From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Thu, 05 Dec 2024 04:12:54 +0000
Message-ID: <361364.rc1870593153@nixpkgs.nixlore.dev>
In-Reply-To: <361364.rc1870369209@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.rc1870369209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1870593153
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,35 +1,35 @@
> [...]
> +    pyserial
>      pyyaml
>      rich
>      setuptools
> -    toybox
>      xlib
> -    pyserial
> -    lsof

I also see:

- `toybox "id"`
- `systemd "udevadm"`
- `systemd "systemd-inhibit"`
- `dbus "dbus-monitor"`
- `efibootmgr`

You can see why I'm nervous this approach might break something, but hopefully it also helps us catch dependencies that snuck into the codebase and not the nixpkgs derivation.
