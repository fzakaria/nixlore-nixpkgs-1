From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Sat, 26 Oct 2024 19:08:42 +0000
Message-ID: <346443.c2439697626@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2439697626
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I've checked and generations that have issues with the bluetooth are all running on linux kernel `6.11.4`. Upgrading again to latest fixed my issue (`6.11.5`).

That matches with the experiment I did. Switching nixpkgs+bluez during the same boot didn't change anything.

With the latest version of nixpkgs-unstable it also seems to be resolved for me.
