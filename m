From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Wed, 22 Nov 2023 23:52:45 +0000
Message-ID: <267335.c1823659861@nixpkgs.nixlore.dev>
In-Reply-To: <267335@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#issuecomment-1823659861
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not an expert of Linux kernel, but according to what I found from internet, `softdep` can configure the loading order between `udev` wrapped kernel modules, instead of underlying kernel modules.


https://www.linuxfromscratch.org/lfs/view/10.1/chapter09/udev.html#:~:text=configure%20modprobe%20to%20load%20the%20wrapper%20after%20udev%20loads%20the%20wrapped%20module.

> configure modprobe to load the wrapper after udev loads the wrapped module.
