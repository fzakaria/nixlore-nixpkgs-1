From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd.network.netdev: add support for WLAN devices
Date: Wed, 18 Oct 2023 16:37:09 +0000
Message-ID: <261505.c1768932186@nixpkgs.nixlore.dev>
In-Reply-To: <261505@nixpkgs.nixlore.dev>
References: <261505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261505#issuecomment-1768932186
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arianvp do you think we need a nixos test for this? I have no idea if we even _can_ test virtual wifi hardware.

It looks like it's possible. https://linuxembedded.fr/2021/01/emulating-wlan-in-linux-part-ii-mac80211hwsim

Looks pretty complicated though.
