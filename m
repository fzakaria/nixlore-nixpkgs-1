From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 15:53:28 +0000
Message-ID: <316852.rc1624697169@nixpkgs.nixlore.dev>
In-Reply-To: <316852.patch.8e0c43ecfd25@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev> <316852.patch.8e0c43ecfd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#discussion_r1624697169
X-GitHub-Login: markuskowa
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

```suggestion
  rtl-sdr-librtlsdr,
```
I guess this got renamed at some point.
