From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:56:53 +0000
Message-ID: <283989.c1912964168@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#issuecomment-1912964168
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually when there's uncertainty about how to build I've pinged some Cling people. Historically this has been @vgvassilev or @Axel-Naumann -- any chance one of you could help us pick which version of LLVM to use with Cling these days?

Like I mentioned, if we have to choose between a vendored LLVM and using one that Nixpkgs contains anyway, we usually prefer the latter.
