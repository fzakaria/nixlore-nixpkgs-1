From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: electron-unwrapped-28.2.10
Date: Wed, 10 Apr 2024 20:04:10 +0000
Message-ID: <303189.c2048346792@nixpkgs.nixlore.dev>
In-Reply-To: <303189@nixpkgs.nixlore.dev>
References: <303189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303189#issuecomment-2048346792
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NekoNoor Because I already fixed it yesterday, it just takes a _loooooooong_ time to rebuild and test everything from scratch. You can check where the fix has landed here: https://nixpk.gs/pr-tracker.html?pr=302544

Currently, it's landed in `master` (simply because it was merged) and `nixos-unstable-small` (which is like `nixos-unstable`, but is updated after only a few major tests pass instead of all of them passing)
