From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 15:10:08 +0000
Message-ID: <411709.c2916708283@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916708283
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How hard is it to make this CI check add a comment, like the "hey you didn't get the merge target of the PR right" check does?

We can't be 100% certain that this isn't a proper commit to the stable branches, which can't be cherry-picked. Although, I'd say those are rather infrequent. The most likely case, by far, is that contributors don't know they should have cherry-picked.

So yeah, I think we could do that.

> include a checkbox that a committer could check showing they paid attention to the matter.

I don't think we'd need that, because the CI job would still fail (?). Once this is fixed, the job would pass... so CI paid attention to that matter!
