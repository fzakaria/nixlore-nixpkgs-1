From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Tue, 15 Oct 2024 18:33:21 +0000
Message-ID: <336633.c2414735723@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2414735723
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why haven't you tried using `hardware.tuxedo-drivers.enable` instead? This will also add `boot.extraModulePackages = [ tuxedo-drivers ];`. Making the package which includes the kernel module available to be easily used.

Also, did you reboot after a `nixos-rebuild switch/boot`? Did you try inserting the module into the kernel manually after building?
