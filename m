From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [Backport release-24.11] workflows/eval: Request reviews from changed package maintainers
Date: Sat, 11 Jan 2025 13:49:18 +0000
Message-ID: <370709.c2585275392@nixpkgs.nixlore.dev>
In-Reply-To: <370709@nixpkgs.nixlore.dev>
References: <370709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370709#issuecomment-2585275392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added three more PRs (see description). Those are not directly related to review requests, but this makes it easier to backport other changes in the future.

I left out any changes to the periodic-merge workflows, because those run on a schedule and thus only from the master anyway. But I had to resolve some merge conflicts for those files, so the "check cherry-picks" should turn up red.
