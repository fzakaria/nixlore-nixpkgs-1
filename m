From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make nixos-firewall-tool dependency configurable
Date: Thu, 14 Nov 2024 16:07:24 +0000
Message-ID: <345861.c2476811378@nixpkgs.nixlore.dev>
In-Reply-To: <345861@nixpkgs.nixlore.dev>
References: <345861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345861#issuecomment-2476811378
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went with the QEMU "my system looks like it speaks ARM even if x86" route. So the whole build process runs through QEMU I guess.

https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_binfmt_QEMU
