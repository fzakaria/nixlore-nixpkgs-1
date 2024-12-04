From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Wed, 04 Dec 2024 23:23:44 +0000
Message-ID: <361364.rc1870409087@nixpkgs.nixlore.dev>
In-Reply-To: <361364.rc1870369209@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.rc1870369209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1870409087
X-GitHub-Login: GaetanLepage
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

You are right. However the previous implementation was far from ideal.
I went with a more deterministic path-patching approach.
