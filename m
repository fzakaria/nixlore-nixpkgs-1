From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Pkgs.idris2-rational: init at 2024-06-29
Date: Sat, 29 Jun 2024 23:09:42 +0000
Message-ID: <323443.c2198369276@nixpkgs.nixlore.dev>
In-Reply-To: <323443@nixpkgs.nixlore.dev>
References: <323443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323443#issuecomment-2198369276
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a gist if you're looking for a bit more to go on (a simple setup for some package you may be writing that depends on `rational`).

https://gist.github.com/mattpolzin/6bc2392fc784c836c6801c4f16157f7d

Again, this doesn't get you too far for `rational` in particular since that package isn't building with the current version of the compiler, but this is a structurally reasonable setup. I'd work on the package in a shell like `nix-shell -A shell`.

I would be happy to give you an example based in flakes too, if that was helpful.
