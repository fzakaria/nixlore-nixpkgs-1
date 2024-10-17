From: "garetroy" <garetroy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No /dev/spidev0.0 after enabling device tree overlay on raspberry pi 4
Date: Thu, 17 Oct 2024 06:00:55 +0000
Message-ID: <268713.c2418571760@nixpkgs.nixlore.dev>
In-Reply-To: <268713@nixpkgs.nixlore.dev>
References: <268713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268713#issuecomment-2418571760
X-GitHub-Login: garetroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix by @ramonacat was later removed.. 

Here is the commit that had the fix:https://github.com/ramonacat/monorepo/blob/788a95625da83a205ee0969df2a8512511e216d4/machines/modules/ananas/hardware.nix
