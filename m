From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Thu, 09 May 2024 16:19:56 +0000
Message-ID: <307528.c2102988660@nixpkgs.nixlore.dev>
In-Reply-To: <307528@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#issuecomment-2102988660
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there isn't really anything prepared for tmpfiles to work on when sysinit.target is reached in the initrd

Maybe we could  use the upstream unit, but rename it to something like `systemd-tmpfiles-initrd-setup.service`.

Otherwise, we might want to patch the upstream wants for this one. I don't know how much sense it makes to use the "normal" `sysinit.target`'s dependencies in the initrd.
