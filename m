From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Thu, 17 Oct 2024 14:11:05 +0000
Message-ID: <336633.c2419665338@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2419665338
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why haven't you tried using hardware.tuxedo-drivers.enable instead? This will also add boot.extraModulePackages = [ tuxedo-drivers ];. Making the package which includes the kernel module available to be easily used.

I also did try `hardware.tuxedo-drivers.enable`

> Also, did you reboot after a nixos-rebuild switch/boot? Did you try inserting the module into the kernel manually after building

Yes both use the switch parameter and then reboot
