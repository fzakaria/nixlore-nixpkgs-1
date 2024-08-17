From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 14:18:45 +0000
Message-ID: <335277.c2294872713@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#issuecomment-2294872713
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should perhaps think about what to do about Vim’s `xxd`. We probably at least want to set the priorities so that this `xxd`, which we like more, takes precedence over Vim’s.

But also maybe we should just drop the `xxd` from Vim or at least `passthru = { inherit xxd; }`? Not sure. No in‐tree packages seem to reference `pkgs.vim.xxd` so it may be largely academic, though it’s a bit sad (albeit admittedly basically irrelevant) to think that users are often going to get a less‐preferred implementation.
