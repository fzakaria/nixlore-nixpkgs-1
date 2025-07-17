From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: update oldestSupportedRelease to 2505
Date: Thu, 17 Jul 2025 06:13:19 +0000
Message-ID: <421510.c3082714599@nixpkgs.nixlore.dev>
In-Reply-To: <421510@nixpkgs.nixlore.dev>
References: <421510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421510#issuecomment-3082714599
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can compute the oldest supported release trivially by looking at the current date.

That is impure. The current date cannot be used because it'd mean the evaluation is different each time it is evaluated.

It would be trivial to automate bumping the value. Maybe we should explore ways that CI can simplify the release process.

However, the fact this PR is still a draft is an example of _why_ there is value in manually bumping the oldest supported release. If it was done automatically, it would have already happened, and the things blocking this PR would've broken.

None of this discussion is really in scope for this PR, though. This PR is just bumping the number, not changing how we bump the number.
