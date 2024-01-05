From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raspberrypi-wireless-firmware, raspberrypi-firmware, linux-rpi: sync to Raspberry Pi OS Bookworm release
Date: Fri, 05 Jan 2024 05:00:38 +0000
Message-ID: <268280.c1878126968@nixpkgs.nixlore.dev>
In-Reply-To: <268280@nixpkgs.nixlore.dev>
References: <268280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268280#issuecomment-1878126968
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to add `linux_rpi5` here too? See #260754: doing so would already technically work with `boot.loader.raspberryPi`, should allow a mostly-supported setup once there are usable U-Boot builds for the Pi 5, and might be able to be used with EDK2.

While Nixpkgs going out of its way to support the Pi 5 was explicitly rejected, I feel like it'd be inconsistent to have vendor kernels in Nixpkgs for every Pi *except* the 5.
