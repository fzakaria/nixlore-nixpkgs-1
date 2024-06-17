From: "ccat3z" <ccat3z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt KVM guest stopped working after upgrade to `nixos-24.05`
Date: Mon, 17 Jun 2024 13:02:52 +0000
Message-ID: <320215.c2173344308@nixpkgs.nixlore.dev>
In-Reply-To: <320215@nixpkgs.nixlore.dev>
References: <320215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320215#issuecomment-2173344308
X-GitHub-Login: ccat3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may caused by a change in ovmf. After resetting nvram by deleting `/var/lib/libvirt/qemu/nvram/*.fd` everything works fine on my host.
