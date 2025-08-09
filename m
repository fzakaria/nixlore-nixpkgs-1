From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Sat, 09 Aug 2025 18:04:40 +0000
Message-ID: <419337.c3171991471@nixpkgs.nixlore.dev>
In-Reply-To: <419337@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#issuecomment-3171991471
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is: this changes electron stuff as well, and electron bump PRs do almost always get backported.

Maybe it would only cause issues when a new major electron version gets added, but still: it will be unfortunate if we have to maintain  non-trivially different info.json files.

We can deal with it, if we need to, but I'd rather avoid the pain.
