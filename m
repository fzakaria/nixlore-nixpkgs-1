From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Wed, 25 Jun 2025 18:58:30 +0000
Message-ID: <371069.c3005829577@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-3005829577
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like `4.review: needs reviewers` and `4.review: needs committer`. I would say the logic should be: is any of the listed (potential) reviewers a committer? This would allow any committer to request their own review at some point, even if they didn't do anything, yet, to just signal "I am planning to drive this PR eventually".

I would not go as far as "any interaction", though. I quite frequently interact with PRs after breaking CI :D to clear up the mess that I caused. I sure wouldn't want to count as "the committer" for all of those.

I'm not sure about the other two (neither your proposal, nor mine, really...).
