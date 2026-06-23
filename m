From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.python3Packages.myst-parser
Date: Tue, 23 Jun 2026 19:14:58 +0000
Message-ID: <387297.c4782619329@nixpkgs.nixlore.dev>
In-Reply-To: <387297@nixpkgs.nixlore.dev>
References: <387297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387297#issuecomment-4782619329
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[A while ago, a pull request that fixes this issue was merged.](https://github.com/NixOS/nixpkgs/pull/450358#event-20580141134) At this point, I can no longer reproduce this issue using 610f6787ce24454ddeb9407940f53892a7aa9aed (a commit that was recently the tip of the `master` branch).

Interestingly enough, the description for the pull request that fixed this issue says:

> Closes #387297

Based on that line in the description, you would think that this issue (#387297) would have automatically been closed, but it wasn’t automatically closed when that pull request got merged. This appears to be a quirk of how GitHub works. [At the moment, GitHub’s documentation about using keywords to link issues to pull requests says:](https://github.com/github/docs/blob/03189d841e653161ad30f031444f491ca01bd680/content/issues/tracking-your-work-with-issues/using-issues/linking-a-pull-request-to-an-issue.md#about-linked-issues-and-pull-requests)

> The special keywords in a pull request description are interpreted only when the pull request targets the repository's _default_ branch. If the pull request targets _any other branch_, then these keywords are ignored, no links are created, and merging the PR has no effect on the issues.

I guess that this issue wasn’t closed automatically because the target branch for that other pull request was the `staging` branch (which isn’t Nixpkgs’s default branch). 

With that GitHub quirk in mind, I’m manually closing this issue.
