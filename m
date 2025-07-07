From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Mon, 07 Jul 2025 17:49:43 +0000
Message-ID: <422562.c3046057747@nixpkgs.nixlore.dev>
In-Reply-To: <422562@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#issuecomment-3046057747
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Portmod build on my side (x86-64 linux). It looks like the way the sandbox is set up does not allow portmod to use its own sandboxing mechanism. It work on my machine, which does have the nix sandbox enabled.

A solution to that may be to disable the failing tests, but that’s about 1/4th of them.

(and otherwise, I’m fine with how you credited me in the re-used commit. It’s not something I bring a lot of attention to anyway)
