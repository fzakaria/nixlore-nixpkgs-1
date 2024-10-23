From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry 4 boot fails with rpi4 kernel, systemd-boot, UEFI
Date: Wed, 23 Oct 2024 18:48:41 +0000
Message-ID: <350689.c2433165735@nixpkgs.nixlore.dev>
In-Reply-To: <350689@nixpkgs.nixlore.dev>
References: <350689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350689#issuecomment-2433165735
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a very early kernel panic then. I've had my fair share of experiences with that sort of problem with UEFI implementations on the RPi and I haven't learned much about how to deal with them. Suffices to say this is not a configuration that the RPi kernel devs support, so mainline might be worth a try. But, like I said, getting kernels to reliably boot on the available UEFI implementations for the RPi4 is rather painful, so this likely is an upstream issue either in the kernel or in the UEFI implementation, not a NixOS issue.
