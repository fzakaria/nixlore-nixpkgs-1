From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sun, 28 Jul 2024 10:49:04 +0000
Message-ID: <330477.c2254471482@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#issuecomment-2254471482
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330477` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- gnuradio3_8Packages.ais

  6 packages failed to build:

- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.grnet
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_8Packages.rds

  10 packages built:

- gnuradio
- gnuradioMinimal
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- sdrpp
- sigdigger
- sigutils
- suscan
- suwidgets
- volk
