From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 07:39:49 +0000
Message-ID: <330477.c2254378764@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254378764
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330477` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds
- gnuradio3_9
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- inspectrum
- qradiolink

  15 packages built:

- gnss-sdr
- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- nixpkgs-manual
- sdrpp
- sigdigger
- sigutils
- suscan
- suwidgets
- volk
