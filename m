From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernelPackages: no sound with nixos 24.11 on RPi4 with Generalplus Technology Inc. USB Audio Device
Date: Tue, 03 Dec 2024 02:12:20 +0000
Message-ID: <361279.c2513388643@nixpkgs.nixlore.dev>
In-Reply-To: <361279@nixpkgs.nixlore.dev>
References: <361279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361279#issuecomment-2513388643
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more data points.

* This was fine with nixos 24.05, and is fine if I revert back to that.
* Changing to the `pkgs-old.linuxPackages_rpi4;` from nixos-24.05 on a nixos24.11 install does not help.
* Changing to the mainstream kernel fixes sound, but then I can't get the rpi4 display working.

So I suspect some sort of user space/kernel space mismatch.
