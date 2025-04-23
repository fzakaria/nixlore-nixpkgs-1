From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Wed, 23 Apr 2025 09:50:49 +0000
Message-ID: <396553.c2823735792@nixpkgs.nixlore.dev>
In-Reply-To: <396553@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#issuecomment-2823735792
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can set `broken = stdenv.cc.isClang` in meta with a TODO.

That would effectively be marking the package as broken unconditionally as (according to a comment in `all-packages.nix`) ponyc does not support gcc.
