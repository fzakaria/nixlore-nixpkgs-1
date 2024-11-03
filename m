From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: update to the newest commits and add assets
Date: Sun, 03 Nov 2024 10:11:38 +0000
Message-ID: <338667.c2453370537@nixpkgs.nixlore.dev>
In-Reply-To: <338667@nixpkgs.nixlore.dev>
References: <338667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338667#issuecomment-2453370537
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way that we can build the game code without the assets, and we add the assets in a separate drv that creates a wrapper?
If so, we could avoid the assets ending up in the cache, since that's kind of wasteful.
