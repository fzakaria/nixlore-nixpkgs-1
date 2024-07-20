From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add unrar license and use
Date: Sat, 20 Jul 2024 17:03:34 +0000
Message-ID: <328698.c2241212882@nixpkgs.nixlore.dev>
In-Reply-To: <328698@nixpkgs.nixlore.dev>
References: <328698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328698#issuecomment-2241212882
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently no consensus to build redistributable non‐free packages on Hydra and I personally feel it would be a bit of a minefield; we already don’t do great at FOOS licence compliance and having Hydra implicitly agree to a bunch of dodgy EULAs would be very risky. Clause 6 is somewhat concerning; strictly‐enforced use restrictions are more fraught than simple “no derivatives” licences.
