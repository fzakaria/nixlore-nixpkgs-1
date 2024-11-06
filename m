From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Wed, 06 Nov 2024 00:42:08 +0000
Message-ID: <348517.c2458478390@nixpkgs.nixlore.dev>
In-Reply-To: <348517@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#issuecomment-2458478390
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally I think `boot.kernel.sysctl` is preferred, given it's much more declarative. @Izorkin is there a reason you prefer the udev rule?

Also, are we sure there's not a *reason* it was done in both places? The git blame for these things is a little hard to follow. Is there a problem caused by the way it is now?
