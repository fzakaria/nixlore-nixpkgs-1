From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Thu, 11 Apr 2024 23:50:40 +0000
Message-ID: <279009.c2050730444@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-2050730444
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry!! I forgot to get back to this.

I was trying to figure out a general way to enable this by default without breaking cli-only & spice setups, but I couldn't really come up with a good solution - so I'll keep the option, but leave it disabled by default.

> Also, is it really that important to enable it in all these tests? I'd rather keep the changes limited to qemu-vm.nix.

It's not essential, but I think it would be nice to have, since those VMs are a lot more pleasant to debug with hardware acceleration. The changes I made only apply to the interactive driver, which wouldn't have any impact on how the tests runs in hydra.
