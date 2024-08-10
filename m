From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Sat, 10 Aug 2024 17:16:35 +0000
Message-ID: <332695.c2282214461@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2282214461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the link to the draft values! I'd say it's a bit hard to apply it directly here though. When a PR introduces a linter problem:
- Not having the check means that either:
  - A reviewer manually complains about it, the author needs to address it (lots of toil for author and reviewer)
  - It goes unnoticed (no toil)
- Having the check that only runs in CI:
  - Author needs to address it only after CI runs (toil only for the author)
- Having the check also running locally
  - Author needs to address it, but can do so with immediate feedback (no toil)

So the tradeoff with the experimental check is between the chance for lots of toil for the author and reviewer, and guaranteed some toil only for the author. Further complicated by how reviewer time is arguably more of a limited resource.
