From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 08:31:49 +0000
Message-ID: <417463.c2979442075@nixpkgs.nixlore.dev>
In-Reply-To: <417463@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#issuecomment-2979442075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you like to handle the `2.status: stale` labels as follows?

We'll need a new workflow/job/step/approach for this, because we currently only look at "most recently updated".. and here we have quite the opposite ;)

But yeah, a quick search finds ~350 PRs which are not labeled stale even though they should be... so this bot doesn't seem to be too reliable (?). I think we can do better with GHA.
