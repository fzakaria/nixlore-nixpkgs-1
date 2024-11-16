From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sat, 16 Nov 2024 16:42:29 +0000
Message-ID: <352277.c2480651937@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2480651937
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to go through and cleanup the dependencies, but I think I'll do that in a different PR to avoid polluting the diff with other changes. The goal of this was to be backwards compatible and just increase testing scope to catch obvious missing dependencies, first. I would like it to be more iterative so I didn't push my change of refactoring the overrides.nix.
