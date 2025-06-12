From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate from pytestFlagsArray to enabledTestPaths (the trivial ones)
Date: Thu, 12 Jun 2025 13:36:36 +0000
Message-ID: <403112.r2921172489@nixpkgs.nixlore.dev>
In-Reply-To: <403112@nixpkgs.nixlore.dev>
References: <403112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403112#pullrequestreview-2921172489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only found one bad change, all others look good.

I'm not sure why you split those up in so many commits. I see no benefit for reviewing, but it must be a lot more work for you. Is that for ofborg?

Personally, I'd just create a single treewide commit, ideally with a reproducible command to run to recreate it. And then I'd run nixpkgs-review on it (ok, yeah, too many rebuilds for that, mhhh).
