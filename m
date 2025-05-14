From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux-rpi & raspberrypifw: stable_20241008 -> stable_20250127, raspberrypiWirelessFirmware: unstable-2024-02-26 -> unstable-2024-12-23
Date: Wed, 14 May 2025 14:30:21 +0000
Message-ID: <386454.c2880470328@nixpkgs.nixlore.dev>
In-Reply-To: <386454@nixpkgs.nixlore.dev>
References: <386454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386454#issuecomment-2880470328
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would really like to upgrade `raspberrypifw` to version `1.20250430` before the release because of #406201. This won't fix the issue for users who are already running NixOS on their Raspberry Pi 4 but it will at least fix the problem for users installing the new release on their Raspberry Pi 4 for the first time.
> 
> What problems could occur if only `raspberrypifw` is updated and not the kernel or the wireless firmware?

I don't know. Historically in embedded world the firmware and the kernel is somewhat coupled and things might break. But since Raspberry Pi has some mainline support, maybe it's fine?

I'm not sure I'm qualified to answer this, and unfortunately I probably won't have enough time to update this before branch off happens on May 16. So I might end up updating this PR after 25.05 release to skip to 20250428 (or newer).
