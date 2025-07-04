From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: increase limit of PR reviewers and assign first few if too many
Date: Fri, 04 Jul 2025 15:17:32 +0000
Message-ID: <422380.c3036664182@nixpkgs.nixlore.dev>
In-Reply-To: <422380@nixpkgs.nixlore.dev>
References: <422380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422380#issuecomment-3036664182
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the worse situation is to have no reviewer at all on the PR.

Well, the idea behind that previously was: If there's so many reviewers to chose from, the author better make a decision and ping those reviewers that are probably most relevant, depending on the change.

By assigning "some" reviewers, you might end up in a situation where the author can't immediately tell whether *all* reviewers have been pinged or only *some* of them. And then you might still miss important reviewers, where a major change is made to their package.

Note that there is also a very different approach to solving the specific problem in the OP:

> This can easily happen if two mid-size teams are maintaining a single package.

If we were able to ping *teams* and not only their members, we'd ping... two teams in this case. Well below the limit. Of course, this requires bigger changes as well.
