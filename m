From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Tue, 19 Mar 2024 20:00:52 +0000
Message-ID: <288641.c2008014476@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-2008014476
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your input @StephenWithPH. I tried updating my Nix packages to see if maybe an nvidia driver update (`545.29.02`) would resolve the issue, but that unfortunately didn't make a difference. I also tried downgrading to the legacy 470 driver (the exact same version even, `470.223.02`) as mentioned in the bug report comment you refer to.

Here is an overview of the nvidia driver packages currently available in the nixos-23.11 channel:

https://search.nixos.org/packages?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=linuxKernel.packages.linux_6_1.nvidia_x11
