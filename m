From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hwinfo: use more up-to-date pci.ids / usb.ids
Date: Tue, 03 Sep 2024 11:06:49 +0000
Message-ID: <339225.c2326244859@nixpkgs.nixlore.dev>
In-Reply-To: <339225@nixpkgs.nixlore.dev>
References: <339225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339225#issuecomment-2326244859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should package [pcie.ids](https://github.com/pciutils/pciids) and [usb.ids](https://sourceforge.net/p/linux-usb/repo/HEAD/tree/trunk/htdocs/usb.ids) and use them?

I prefer keeping things in sync with systemd so that udev agrees with us on the same names as it makes debugging easier. We want to use this in https://github.com/numtide/nixos-facter
Packaging those files separate sounds like more maintenance work for just one package. We would have to maintain a project like https://github.com/Mic92/iana-etc to have a stable source.
