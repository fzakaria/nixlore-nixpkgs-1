From: "ymstnt" <ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry 4 boot fails with rpi4 kernel, systemd-boot, UEFI
Date: Wed, 23 Oct 2024 17:56:57 +0000
Message-ID: <350689.c2433017106@nixpkgs.nixlore.dev>
In-Reply-To: <350689@nixpkgs.nixlore.dev>
References: <350689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350689#issuecomment-2433017106
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are using [pftf/RPi4](https://github.com/pftf/RPi4) which provides installable builds of [official EDK2 Raspberry Pi 4 UEFI firmware](https://github.com/tianocore/edk2-platforms/tree/master/Platform/RaspberryPi/RPi4).

When this "error" happens, the Raspberry does not boot, which means we can't connect over SSH, nor can I login using a monitor and keyboard.

We haven't tried the `console=` param though, but considering SSH doesn't work and the Raspberry doesn't appear online, I'd say it really gets stuck at the boot process.
