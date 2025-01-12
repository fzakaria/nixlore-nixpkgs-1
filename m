From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: fix strictDeps build
Date: Sun, 12 Jan 2025 21:07:49 +0000
Message-ID: <373209.c2585916898@nixpkgs.nixlore.dev>
In-Reply-To: <373209@nixpkgs.nixlore.dev>
References: <373209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373209#issuecomment-2585916898
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for cross compilation, it isn't something I've tested upstream yet. I had reports (from Void packagers?) that they had it working with a patch that I added a couple of versions back, but I haven't actually done any cross building myself yet. It's certainly something I'd _like_ to see working.

Can you reference us to that patch? I suspect that the way Lua packages are tested for existence in the lua environment is what makes this fail (at least nowadays).
