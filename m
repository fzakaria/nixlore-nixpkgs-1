From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Sat, 18 Nov 2023 12:24:12 +0000
Message-ID: <267259.c1817495028@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1817495028
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I do, even two different account types (personal account, one business account with enforced 2FA)

I have two ideas in mind, 

something is broken because your system is built from master (I tested it on stable and unstable, alwayse gnome)

something is missing because you use sway not gnome that is enabled by the nixos module, do you have gnome-keyring and network-manager working?

After thinking more about it I suspect the second option "gnome vs sway" more than the first
