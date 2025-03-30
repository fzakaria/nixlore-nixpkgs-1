From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Sun, 30 Mar 2025 11:02:23 +0000
Message-ID: <290077.c2764503517@nixpkgs.nixlore.dev>
In-Reply-To: <290077@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#issuecomment-2764503517
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nezia1 I would gently suggest that discussion about this PR happen on this PR (particularly since I can't reply to your discord message, for unclear reasons).

I'm okay with that. As the PR went stale, I've been looking to pick it back up especially considering the amount of work that has been done from your side and from @jopejoe1's.

I've mostly been wondering about the values in the krisp patcher script; specifically the long strings of characters that seem derived from something:

- Could those be automatically re-calculated on each new release, or would they need to be manually sourced?
- How exactly are they derived? I saw the comment but I'm not sure what we're running `objdump` on.
