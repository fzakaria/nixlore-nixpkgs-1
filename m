From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] {SDL2_classic, sdl2-compat}: add passthru.sdlLibs
Date: Fri, 16 May 2025 10:05:37 +0000
Message-ID: <407174.c2886271993@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174#issuecomment-2886271993
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is only `pygame{,-ce}` and `moonlight-qt` that is stuck on old SDL2, with #407574 as a proposed fix for `moonlight-qt`. We might not need to do this at all if we can just move the last remaining users away from `SDL2_classic`.
