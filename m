From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Wed, 16 Oct 2024 16:21:57 +0000
Message-ID: <349079.c2417312018@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2417312018
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of `nix run nixpkgs#nixpkgs-review -- rev HEAD`

```
--------- Report for 'x86_64-linux' ---------
18 packages failed to build:
abracadabra gnss-sdr gnuradio gnuradio3_8 gnuradio3_8Packages.ais gnuradio3_8Packages.grnet gnuradio3_8Packages.limesdr gnuradio3_8Packages.osmosdr gnuradio3_8Packages.osmosdr.dev gnuradio3_8Packages.rds gnuradioMinimal gnuradioPackages.osmosdr gnuradioPackages.osmosdr.dev gqrx gqrx-gr-audio gqrx-portaudio python312Packages.soapysdr-with-plugins qradiolink

21 packages built:
cubicsdr dump1090 gnuradio3_8Minimal inspectrum openwebrx openwebrx.dist pothos python311Packages.soapysdr-with-plugins rtl_433 sdrangel sdrpp sigdigger soapysdr-with-plugins soapyuhd srsran suscan uhd uhd.dev uhdMinimal uhdMinimal.dev welle-io
```
