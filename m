From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_20
Date: Sun, 21 Jul 2024 03:31:33 +0000
Message-ID: <326150.c2241440327@nixpkgs.nixlore.dev>
In-Reply-To: <326150@nixpkgs.nixlore.dev>
References: <326150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326150#issuecomment-2241440327
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tie The first time, when I noticed the problem, I let it run for a few hours but it was going nowhere. After that, while writing this issue, I let it run only for a bit and saved that log. Might be that it wasn't in fact looping, but it was at least taking much longer than it should.

That said, the issue is fixed now for me, so I'm closing this. Also, I tried earlier building from the above PR's branch, and it attempted to build the world for 14 hours and then failed some tests and aborted… If @tie you're interested, I can add more info in the PR.
