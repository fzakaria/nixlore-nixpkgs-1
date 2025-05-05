From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Mon, 05 May 2025 12:09:51 +0000
Message-ID: <404323.rc2073323052@nixpkgs.nixlore.dev>
In-Reply-To: <404323.rc2073268323@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev> <404323.rc2073268323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#discussion_r2073323052
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/usb-modeswitch/data.nix b/pkgs/by-name/us/usb-modeswitch/data.nix
> @@ -21,7 +21,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    prePatch = ''

Right, done!
