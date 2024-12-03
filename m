From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Tue, 03 Dec 2024 18:35:23 +0000
Message-ID: <361364.rc1868219054@nixpkgs.nixlore.dev>
In-Reply-To: <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1868219054
X-GitHub-Login: NickCao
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

The dependency list here kind of mismatches https://github.com/hhd-dev/hhd/blob/v3.6.2/pyproject.toml#L19-L24 ?
