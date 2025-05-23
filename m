From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Fri, 23 May 2025 03:28:37 +0000
Message-ID: <409851.c2903141542@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#issuecomment-2903141542
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference with this is it is only the stdenv, there's a lot of packages (like Steam) which need some sort of cross environment to invoke. I'm currently working on the machinery for `crossStdenv`, currently testing the replacement for `pkgsCross.arm-embedded.stdenv` which is `crossStdenv.libc.newlib.configs.arm-none-eabi`. As you can see by that name, it follows what was brought up at https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827478701.
