From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blaze: darwin support
Date: Sat, 20 Jul 2024 19:52:21 +0000
Message-ID: <322251.c2241277563@nixpkgs.nixlore.dev>
In-Reply-To: <322251@nixpkgs.nixlore.dev>
References: <322251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322251#issuecomment-2241277563
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that’s the bottleneck :) We would either need to find someone with a Mac Studio or two they’re not really using, or see if we can get some Hydra slots to slowly churn away at the endeavour. And it’s a little bit sad that a significant fraction of those CPU cycles will probably go towards builds that were doomed from the start, of course. But the end result would be nice.

Are you in the Nix on macOS Matrix room?
