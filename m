From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rauth: drop
Date: Sat, 27 Jul 2024 13:56:49 +0000
Message-ID: <330417.c2254156410@nixpkgs.nixlore.dev>
In-Reply-To: <330417@nixpkgs.nixlore.dev>
References: <330417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330417#issuecomment-2254156410
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m inclined to drop this; no in‐tree users, and “OAuth library that hasn’t been updated in a decade” is a very scary sequence of words. OAuth is security-critical and tricky, and there have certainly been OAuth best practices established in the past decade since this was touched at all. I suspect the only reason there isn’t an obvious `knownVulnerabilities` we can slap on this is because, with only 29 reverse dependencies on PyPI, it’s not widely used enough to have gotten attention from security researchers.
