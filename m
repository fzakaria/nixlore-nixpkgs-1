From: "ramonacat" <ramonacat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No /dev/spidev0.0 after enabling device tree overlay on raspberry pi 4
Date: Wed, 22 Nov 2023 10:45:02 +0000
Message-ID: <268713.c1822526656@nixpkgs.nixlore.dev>
In-Reply-To: <268713@nixpkgs.nixlore.dev>
References: <268713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268713#issuecomment-1822526656
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been fighting the same problem the past few days, not sure if this solution is correct, but it seems to work: https://github.com/ramonacat/nix-configs/blob/main/machines/modules/ananas/hardware.nix#L36
