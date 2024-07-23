From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_texinfo:_set_texinfo=5Fcv=5Fsys=5Ficonv=5Fconve?= =?utf-8?q?rts=5Feuc=5Fcn=3Dyes_when_cross_comp=E2=80=A6?=
Date: Tue, 23 Jul 2024 20:44:52 +0000
Message-ID: <328919.r2195043210@nixpkgs.nixlore.dev>
In-Reply-To: <328919@nixpkgs.nixlore.dev>
References: <328919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328919#pullrequestreview-2195043210
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for fixing this!

`nix build github:NickCao/nixpkgs/2ea2276b3032dc1ae8d21d23fd87b1fc5c3f0f66#pkgsCross.raspberryPi.texinfoInteractive` successfully builds texinfo.

I verified the binaries to be working by executing them using QEMU.

ACK from my side.

Reviewed-by: jue89 <jue89@users.noreply.github.com>
