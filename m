From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Sat, 21 Jun 2025 23:29:29 +0000
Message-ID: <418504.c2993817821@nixpkgs.nixlore.dev>
In-Reply-To: <418504@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#issuecomment-2993817821
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, there's one thing that could speed the whole labeling up big time: Running this with a separate token. If that was a token only used for this use-case, then we could get up to 5k requests / hour.

Interesting idea...

Would a GitHub App work, or does that still count towards the "installation's" rate-limit?

I guess if this is a one-time thing, then using a real user's (or a "machine" user's) Personal Access Token isn't _too_ horrible.

Theoretically, we could even run a tweaked workflow in a fork, but hardcode it to target this repo. That way we don't need to merge anything into nixpkgs to achieve this one-time pass.
