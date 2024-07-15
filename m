From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0 -> 12.1.0-unstable-2024-07-02; allow enabling wlroots support
Date: Mon, 15 Jul 2024 00:50:27 +0000
Message-ID: <327228.c2227551122@nixpkgs.nixlore.dev>
In-Reply-To: <327228@nixpkgs.nixlore.dev>
References: <327228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327228#issuecomment-2227551122
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the fence if I should add a new attr `flameshot-wlr` or something, or enable wlr support by default (not sure if enabling the grim flag will break anything for non-wlr users?). I've tested with wlr support on sway, and screenshots appear to work as hoped.
