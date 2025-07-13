From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: 0.24 -> 0.26
Date: Sun, 13 Jul 2025 21:13:34 +0000
Message-ID: <420677.c3067304587@nixpkgs.nixlore.dev>
In-Reply-To: <420677@nixpkgs.nixlore.dev>
References: <420677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420677#issuecomment-3067304587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420677`
Commit: `a0ff2daceabe8780b3d33eab11cf9e88463e161a`

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- gnss-sdr
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- qradiolink
- trunk-recorder

  :white_check_mark: 29 packages built:

- abracadabra
- clight
- clightd
- cubicsdr
- dump1090-fa
- dumphfdl
- iio-oscilloscope
- inputplumber
- libad9361
- libiio
- libiio.dev
- libiio.lib
- libiio.python (python313Packages.libiio, python313Packages.libiio.dev, python313Packages.libiio.lib, python313Packages.libiio.python)
- openwebrx
- openwebrx.dist
- pothos
- python312Packages.libiio (python312Packages.libiio.dev, python312Packages.libiio.lib, python312Packages.libiio.python)
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- satdump
- sdrangel
- sdrpp
- sigdigger
- soapyplutosdr
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
