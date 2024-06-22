From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: catppuccin-cursors incorrect symlinks with home-manager
Date: Sat, 22 Jun 2024 18:21:33 +0000
Message-ID: <321781.c2184139169@nixpkgs.nixlore.dev>
In-Reply-To: <321781@nixpkgs.nixlore.dev>
References: <321781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321781#issuecomment-2184139169
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing happened [with catppuccin-gtk](https://github.com/NixOS/nixpkgs/issues/298926#issuecomment-2018201465). As I mentioned there, sure we could standardise case/naming/etc within nixpkgs, but it'd be even more confusing for a new user to read the upstream code/docs and find that nixpkgs is doing something completely different. Hence I'd suggest we (continue to) follow upstream.
