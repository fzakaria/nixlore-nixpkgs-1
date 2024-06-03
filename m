From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 19:09:20 +0000
Message-ID: <316852.rc1624924640@nixpkgs.nixlore.dev>
In-Reply-To: <316852.patch.8e0c43ecfd25@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev> <316852.patch.8e0c43ecfd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#discussion_r1624924640
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdr-j-fm/default.nix b/pkgs/applications/radio/sdr-j-fm/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  fftwFloat,
> +  libsamplerate,
> +  portaudio,
> +  libusb1,
> +  libsndfile,
> +  airspy,
> +  rtl-sdr,
> +  sdrplay,

This package is `unfree`. One could consider to make it optional. (I have no strong opinion on this)
