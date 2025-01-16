From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 20:57:42 +0000
Message-ID: <369988.r2557251369@nixpkgs.nixlore.dev>
In-Reply-To: <369988@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#pullrequestreview-2557251369
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good overall! Haven’t done an in‐depth C++ code review, but these are substantially similar to the patches we’ve already been using and I trust your testing on that front. Mostly nits follow, I’d be okay seeing this merged as‐is, though we’re weeks out from the next `staging-next` anyway so hopefully bikeshedding shouldn’t cause any delays.
