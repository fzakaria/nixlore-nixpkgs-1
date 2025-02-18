From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Tue, 18 Feb 2025 09:00:59 +0000
Message-ID: <382282.c2664995686@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2664995686
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess that was my bad. I understood the time of the "Stamp" commit to be the time of "tag", but that's not true. They "stamped" the release: https://github.com/postgres/postgres/commit/f8554dee417ffc4540c94cf357f7bf7d4b6e5d80

But they didn't push the tarballs, yet, and didn't tag this commit, yet. This will happen Thursday.

What's the timeline for current staging-next?

With the stamp done, we could temporarily update to a specific git revision, it would still carry the right version number etc. - I can work on that immediately.
