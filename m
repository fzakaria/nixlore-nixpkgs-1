From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: log rate limits consistently
Date: Mon, 23 Jun 2025 10:25:41 +0000
Message-ID: <419080.c2995854989@nixpkgs.nixlore.dev>
In-Reply-To: <419080@nixpkgs.nixlore.dev>
References: <419080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419080#issuecomment-2995854989
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we running into api limits at the moment?

Not during regular operation, no. We hit api limits once, when I triggered a manual labeling run to go back, I think 24 hours or so.

I would like to go back a few days, because we fixed a bug recently and I would like to re-label the PRs since last week - thus I am investigating how to build something that will not lead to accidentally exhausting all limits.
