From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 16:25:11 +0000
Message-ID: <316852.rc1624741517@nixpkgs.nixlore.dev>
In-Reply-To: <316852.rc1624697169@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev> <316852.rc1624697169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#discussion_r1624741517
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdr-j-fm/default.nix b/pkgs/applications/radio/sdr-j-fm/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  qwt,
> +  fftwFloat,
> +  libsamplerate,
> +  portaudio,
> +  libusb,
> +  libsndfile,
> +  airspy,
> +  librtlsdr,

> I guess this got renamed at some point.

Thanks for noticing. The correct package (without alias) is `rtl-sdr`. `rtl-sdr-librtlsdr` is different.
