From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix,stdenv}: log hook information only if NIX_DEBUG >= 1; provide means to set it
Date: Thu, 01 Aug 2024 05:52:31 +0000
Message-ID: <331383.c2262096702@nixpkgs.nixlore.dev>
In-Reply-To: <331383@nixpkgs.nixlore.dev>
References: <331383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331383#issuecomment-2262096702
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's indeed correct, it being an impurity is the whole point. Same drv, different log output.

If your derivation used `NIX_DEBUG` to decide on anything other than whether to display additional info during the build and therefore causes the output to change, I'd consider that to be a bug in your derivation though.
