From: "Cylis-Dragneel" <Cylis-Dragneel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.persistent-breakpoints-nvim: init at 2025-03-22
Date: Mon, 14 Apr 2025 11:32:26 +0000
Message-ID: <398543.c2801408306@nixpkgs.nixlore.dev>
In-Reply-To: <398543@nixpkgs.nixlore.dev>
References: <398543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398543#issuecomment-2801408306
X-GitHub-Login: Cylis-Dragneel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` locally as I would end up running out of memory, but I did run `nix-build -A vimPlugins.persistent-breakpoints-nvim` and it built successfully.

It's my first time contributing in general and to nixpkgs, so any feedback is appreciated.
