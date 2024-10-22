From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 22 Oct 2024 08:29:46 +0000
Message-ID: <325037.c2428611009@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2428611009
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might have noticed, by scrolling up, that including the upstream systemd service was something I have added on request - not by my own discretion. Initially this PR was intended solely to close a stale PR (which hardens the systemd service, and nothing else). The tone of your message is *entirely* unwarranted.

Then came the first request to use the upstream service, which didn't hear any negative feedback. In fact, the response was "I *don't particularly care* how we reach hardening parity with what we have right now". Great.

Frankly I'm getting a bit tired of getting pushed back and forth. "Do this", "don't to that", "wait that's a wrong word change that" (and I'm not even given the courtesy of proper spelling)... Enough is enough.

Edit: The regression in the service was caused by an oversight in me resolving merge conflicts. Not a slight on anyone's behalf, but those things happen when something takes 4 months to make the least amount of progress.
