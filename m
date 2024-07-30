From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 11:20:17 +0000
Message-ID: <331014.c2258112107@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2258112107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sched-ext is a promising upcoming linux-kernel feature that's probably going to be merged in next two or three linux-releases. (It was submitted for this linux-next cycle, but ultimately got stalled)

Why not waiting, then? FOMO?
I love early-adopting things, however this is too early and, as pointed out above, too time-consuming for the current Nixpkgs staff.

> Adding a kernel with the patchset applied will let us test the upcoming changes and prepare for the actual release.

Not compelling. We can still wait the next releases of mainstream kernel, given that they will come with this feature.
