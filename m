From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapybladerf: 0.4.1 -> 0.4.2
Date: Sun, 16 Mar 2025 21:45:23 +0000
Message-ID: <390382.c2727663544@nixpkgs.nixlore.dev>
In-Reply-To: <390382@nixpkgs.nixlore.dev>
References: <390382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390382#issuecomment-2727663544
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390382 --checkout commit`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- sdrangel
- trunk-recorder
- welle-io

  :white_check_mark: 10 packages built:

- cubicsdr
- dump1090
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- sdrpp
- sigdigger
- soapybladerf
- soapysdr-with-plugins
- suscan
