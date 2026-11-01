From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: console font overriden by later boot process
Date: Sun, 01 Nov 2026 09:24:31 +0000
Message-ID: <413128.c6556077072@nixpkgs.nixlore.dev>
In-Reply-To: <413128@nixpkgs.nixlore.dev>
References: <413128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413128#issuecomment-6556077072
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6\. this is a kernel bug and it happens with either initrd implementation

i used a non-systemd initramfs up until its deprecation and with `amdgpu` in `boot.initrd.kernelModules` it loaded the module before setting up the font (and with the module it even restored brightness)
