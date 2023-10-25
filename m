From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm64 prl-tools not compiling on kernel v6.5.x
Date: Wed, 25 Oct 2023 10:11:33 +0000
Message-ID: <263311.c1778939546@nixpkgs.nixlore.dev>
In-Reply-To: <263311@nixpkgs.nixlore.dev>
References: <263311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263311#issuecomment-1778939546
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed a new DMG is available with Linux 6.5 mentioned in the [release notes](https://kb.parallels.com/en/129860):

https://download.parallels.com/desktop/v19/19.1.0-54729/ParallelsDesktop-19.1.0-54729.dmg

Not sure how to patch `pkgs.linuxKernel.packages.linux_6_5.prl-tools` locally to test this.
