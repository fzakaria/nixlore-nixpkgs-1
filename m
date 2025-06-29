From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Sun, 29 Jun 2025 15:21:52 +0000
Message-ID: <419402.c3016783417@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3016783417
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was OK with the separate commits when they were logically minimal/moving forward in the same direction, but now commit 1 adds custom check phase that commit 2 undoes. That's unneeded "noise", and unrelated to the trivial version bump of commit 2.

I think a single commit is the easiest/most logical thing to do, but if you want to keep the separate commits, they should be on topic and not move in one direction and then change again in the same PR.
