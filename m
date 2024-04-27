From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.0200 -> 9.1.0377
Date: Sat, 27 Apr 2024 22:01:58 +0000
Message-ID: <307189.r2026751994@nixpkgs.nixlore.dev>
In-Reply-To: <307189@nixpkgs.nixlore.dev>
References: <307189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307189#pullrequestreview-2026751994
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`vim` builds nicely, but this needs to target `staging` due to the number of re-builds.

To do so:

1. Mark the PR as draft.
2. `git rebase -i staging`, pare it down to just your commit, and `git push --force-with-lease`.
3. Update the targeted branch in the PR to staging.
4. See that the commits listed on GitHub are what you want.
5. Mark as ready for review.
