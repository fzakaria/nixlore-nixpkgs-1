From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Thu, 31 Oct 2024 14:45:09 +0000
Message-ID: <349079.r2408183341@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#pullrequestreview-2408183341
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The 2 failed packages were failing before.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349079`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- abracadabra
- python312Packages.soapysdr-with-plugins

  :white_check_mark: 38 packages built:

- cubicsdr
- dump1090
- gnss-sdr
- gnuradio
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds
- gnuradioMinimal
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- openwebrx
- openwebrx.dist
- pothos
- python311Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- srsran
- suscan
- swig3
- uhd
- uhd.dev
- uhdMinimal
- uhdMinimal.dev
- welle-io

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
