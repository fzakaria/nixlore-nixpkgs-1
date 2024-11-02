From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix `hardeningEnable` with `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 14:25:00 +0000
Message-ID: <353131.c2453007406@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131#issuecomment-2453007406
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(FWIW I would love it if we could turn structured attributes on by default for 25.05! Though it’s not the kind of thing we should do late in the cycle, so it’s fine if it slips.)

Edit: Ah, though I guess this is just about a `stdenv` rebuild vs. Nix eval‐time? I think that can just go in `staging`, we’re rebuilding `stdenv`s next cycle anyway…
