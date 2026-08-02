From: "jyap808" <jyap808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: STM32CubeProgrammer
Date: Sun, 02 Aug 2026 21:24:34 +0000
Message-ID: <355181.c5160409016@nixpkgs.nixlore.dev>
In-Reply-To: <355181@nixpkgs.nixlore.dev>
References: <355181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355181#issuecomment-5160409016
X-GitHub-Login: jyap808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know it has been a while, but I needed to use the CLI, so I threw opencode at it. The CLI tool is working on my machine (Nixos 26.05) using the code on my github here: https://github.com/spike314/stm32cubeprogrammer.nix
> 
> I don't use J-link, so I didn't look at that issue raised in the pull request. I checked ST Micro website and STM32CubeProgrammer version 2.21.0 is still current, so that is nice.

I updated to the latest version 2.23.0 using yours as a base. Some minor changes made such as fixing a deprecation warning.

~~GUI didn't work (didn't debug it further since I don't need it).~~ CLI works fine. Running NixOS 26.05.

https://github.com/jyap808/nix-custom-pkgs/blob/main/pkgs/stm32cubeprogrammer.nix

UPDATE 20260817: GUI tested and works fine through invoked Java launcher
