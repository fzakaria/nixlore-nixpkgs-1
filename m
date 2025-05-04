From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3 3.2.12 and sdl2-compat 2.32.56
Date: Sun, 04 May 2025 22:14:25 +0000
Message-ID: <404228.c2849467723@nixpkgs.nixlore.dev>
In-Reply-To: <404228@nixpkgs.nixlore.dev>
References: <404228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404228#issuecomment-2849467723
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this change affects 3128 packages. Will take a while to report back findings of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` but I did spot check a few and so far so good.
