From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio.unwrapped: 3.10.7.0 -> 3.10.8.0
Date: Thu, 21 Dec 2023 16:14:02 +0000
Message-ID: <275645.c1866585770@nixpkgs.nixlore.dev>
In-Reply-To: <275645@nixpkgs.nixlore.dev>
References: <275645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275645#issuecomment-1866585770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275645` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio

  5 packages built:

- gnss-sdr
- gnuradio
- gnuradio3_9
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradio3_9Packages.grnet
