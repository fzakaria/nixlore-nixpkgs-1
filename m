From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3_4_{8_5,8,11,12}: fix clang-19 build
Date: Fri, 27 Dec 2024 21:08:36 +0000
Message-ID: <368333.c2564033099@nixpkgs.nixlore.dev>
In-Reply-To: <368333@nixpkgs.nixlore.dev>
References: <368333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368333#issuecomment-2564033099
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the work in any case. Apologies you didn't see the PR before doing the work, I wish there was some preflight "this derivation is being touched by that PR" dashboard...

no worries. I was involved in the llvm-19 compiler bump so have just been fixing issues for 2 months... this one was pretty easy as clang-19 is just complaining about dead code.
