From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bmputil: init at 0.1.3
Date: Mon, 30 Dec 2024 21:01:40 +0000
Message-ID: <367176.rc1899789559@nixpkgs.nixlore.dev>
In-Reply-To: <367176.rc1899177124@nixpkgs.nixlore.dev>
References: <367176@nixpkgs.nixlore.dev> <367176.rc1899177124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367176#discussion_r1899789559
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmputil/50-blackmagic.conf b/pkgs/by-name/bm/bmputil/50-blackmagic.conf
> @@ -0,0 +1 @@
> +SUBSYSTEMS=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="6018", GROUP="plugdev", MODE="0666"

Probably form [here](https://github.com/blackmagic-debug/blackmagic/blob/86704be968af4a8aa16e01a5f409e04028819391/driver/99-blackmagic-plugdev.rules#L11) would it be sensible to include the line via `pkgs.blackmagic.src` ?
