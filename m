From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-rpi: 6.1.63-stable_20231123 -> 6.6.31-stable_20240529; raspberrypifw: stable_20231123 -> 1.20240529; raspberrypiWirelessFirmware: unstable-2023-11-15 -> unstable-2024-02-26
Date: Tue, 05 Mar 2024 02:36:16 +0000
Message-ID: <292880.c1977840857@nixpkgs.nixlore.dev>
In-Reply-To: <292880@nixpkgs.nixlore.dev>
References: <292880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292880#issuecomment-1977840857
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some failures building linux_rpi for 32-bit lately, I wonder whether this fixes it.

@ofborg build pkgsCross.raspberryPi.linux_rpi0
