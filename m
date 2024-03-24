From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot broken on Raspberry Pi CM4 when using linux_rpi4 kernel package
Date: Sun, 24 Mar 2024 01:34:29 +0000
Message-ID: <270343.c2016657272@nixpkgs.nixlore.dev>
In-Reply-To: <270343@nixpkgs.nixlore.dev>
References: <270343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270343#issuecomment-2016657272
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used `linux_rpi4` on a CM4 for more than a year, and never had boot issues. I do have `bcm2711-rpi-cm4.dtb` in my dtbs folder.

Is your CM4's bootloader EEPROM updated? You might also want to check your firmware partition's `config.txt` (although the one included with the NixOS SD image has worked for me).
