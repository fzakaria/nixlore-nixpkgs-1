From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Tue, 03 Dec 2024 20:23:33 +0000
Message-ID: <361364.rc1868320423@nixpkgs.nixlore.dev>
In-Reply-To: <361364.rc1868219054@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.rc1868219054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1868320423
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,35 +1,41 @@
> [...]
>      kmod
> +    lsof
> +    pyserial
>      pyyaml
>      rich
>      setuptools
>      toybox
>      xlib

Upstream's arch linux pkgbuild has lsof listed as a dependency (https://github.com/hhd-dev/hhd/commit/7e233a11227f40632755dda0d9a97e0c96d5decc)
