From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-rpi & raspberrypifw: stable_20241008 -> stable_20250127, raspberrypiWirelessFirmware: unstable-2024-02-26 -> unstable-2024-12-23
Date: Wed, 14 May 2025 12:04:23 +0000
Message-ID: <386454.c2879945198@nixpkgs.nixlore.dev>
In-Reply-To: <386454@nixpkgs.nixlore.dev>
References: <386454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386454#issuecomment-2879945198
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like to upgrade `raspberrypifw` to version `1.20250430` before the release because of #406201. This won't fix the issue for users who are already running NixOS on their Raspberry Pi 4 but it will at least fix the problem for users installing the new release on their Raspberry Pi 4 for the first time.

What problems could occur if only `raspberrypifw` is updated and not the kernel or the wireless firmware?
