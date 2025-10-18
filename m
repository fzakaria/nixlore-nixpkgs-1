From: "MarcelRobitaille" <MarcelRobitaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: STM32CubeProgrammer
Date: Sat, 18 Oct 2025 21:24:56 +0000
Message-ID: <355181.c3418828241@nixpkgs.nixlore.dev>
In-Reply-To: <355181@nixpkgs.nixlore.dev>
References: <355181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355181#issuecomment-3418828241
X-GitHub-Login: MarcelRobitaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone able to get the GUI working? It seems like it's trying to use `bin/STM32CubeProgrammerLauncher`, which is a statically linked executable, as a jar. I patched the bash script `bin/STM32CubeProgrammer` to not pipe everything to /dev/null, and I see `Error: Invalid or corrupt jarfile /home/marcel/code/stm32cubeprogrammer_nix/result/bin//STM32CubeProgrammerLauncher`. I'm pretty new to nix, but I don't think this derivation somehow patches this file, so I don't see why there is a difference with respect to the AUR package.

I'm really surprised that we can't get STM32CubeProgrammer to work. I have [a working derivation for STM32CubeIDE](https://github.com/MarcelRobitaille/stm32cubeide.nix), which is a much much more complicated application, which I understand to be package in a similar way.
