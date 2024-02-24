From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 13:33:56 +0000
Message-ID: <291129.c1962365408@nixpkgs.nixlore.dev>
In-Reply-To: <291129@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#issuecomment-1962365408
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinkcreeper100 Thanks for testing! Ah dang! That might be #8567 at work…

Could you check whether `/nix/store/bsrazmw8j1yd4h0vnqkx3a7pbcfr2i7x-source` (the output path of the unhappy source derivation) is still created, and if so, make a zip file of it, and upload it somewhere? That way, I could compare it to my copy, and check what goes wrong.

Alternatively, we could fall back to @winny-'s original solution to just hardcode the revision number in the CMake build process...
