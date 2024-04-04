From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlcplus: 4.12.3 -> 4.13.0
Date: Thu, 04 Apr 2024 13:44:14 +0000
Message-ID: <297272.rc1551715759@nixpkgs.nixlore.dev>
In-Reply-To: <297272.rc1546401329@nixpkgs.nixlore.dev>
References: <297272@nixpkgs.nixlore.dev> <297272.rc1546401329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297272#discussion_r1551715759
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
> @@ -1,30 +1,22 @@
> [...]
> -      sha256 = "1zhrg6ava1nyc97xcx75r02zzkxmar0973w4jwkm5ch3iqa8bqnh";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ qmake pkg-config ];
>    buildInputs = [
> -    udev qtmultimedia qtscript alsa-lib ola libftdi1 libusb-compat-0_1 libsndfile libmad
> +    udev qtmultimedia qtscript qt5.qtserialport alsa-lib ola libftdi1 libusb-compat-0_1 libsndfile libmad

Of course, you still need to add it to the input of the derivation function.
