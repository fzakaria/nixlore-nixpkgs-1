From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Sun, 13 Apr 2025 23:12:13 +0000
Message-ID: <394797.c2800171972@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2800171972
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the purpose, this way we can set up pings for teams, not just all members on that team. I think it would be more useful to have it be backwards compatible, though -- if you start specifying `teams` it just does the same thing as adding all those members as maintainers under the hood, for now, until we find better ways to expose that meta somewhere.
