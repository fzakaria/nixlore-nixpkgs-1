From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Wed, 24 Sep 2025 00:00:03 +0000
Message-ID: <421549.c3325931426@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3325931426
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have drafted some release notes for the breaking changes, which are available at [alois31@73bd813](https://github.com/alois31/nixpkgs/commit/73bd813ac9182179665b66ced660740b059a3dab)

@alois31 Thank you. That was very useful. I used the table as verbatim, and attempted to stay as succinct as your version while providing a bit more guidance to users of configurations that relied on automatic firmware and firmware feature handling of QEMU. I'm naïvely operating under the assumption more people had `<os firmware='efi'>` in their domain configs due to that being default with GNOME Boxes, virt-manager, and virsh when creating. I believe the release notes are correct but would really appreciate more pair of eyes and hands fact checking them.
