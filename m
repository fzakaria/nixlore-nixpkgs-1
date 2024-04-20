From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: too many opened pull requests from @r-ryantm
Date: Sat, 20 Apr 2024 04:21:27 +0000
Message-ID: <305445.c2067545330@nixpkgs.nixlore.dev>
In-Reply-To: <305445@nixpkgs.nixlore.dev>
References: <305445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305445#issuecomment-2067545330
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* r-ryantm will open a dupe PR under the exact same attrname, if you close its earlier PR instead of marking it as draft
* Most PRs result in double-pings to maintainers (once from r-ryantm, once from borgo)
* The number of PRs is so overwhelming that I've taken to filtering `-author:r-ryantm` to avoid drowning out actual contributors
* May be a lesser concern, but `nixpkgs-update` becomes yet another place (aside from our numerous update scripts and things like `nix-init`) that needs updating when our packaging standards change. And it's unfortunately out-of-tree. So the r-ryantm PR has to be marked draft while a contributor creates a compliant PR closing the bot's PR (adding more noise)
