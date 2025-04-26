From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Sat, 26 Apr 2025 18:31:42 +0000
Message-ID: <396553.c2832511867@nixpkgs.nixlore.dev>
In-Reply-To: <396553@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#issuecomment-2832511867
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR to pony 0.59.0. Notably, I just tried building with GCC now despite there being a comment in `all-packages.nix` stating that that isn't supported. It all works, though and now, we're not getting the build failure we're experiencing with the LLVM stdenv.
