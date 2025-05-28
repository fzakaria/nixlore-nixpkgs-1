From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ci/check-cherry-picks: fail without proper cherry-pick
Date: Wed, 28 May 2025 15:40:38 +0000
Message-ID: <411709.c2916804988@nixpkgs.nixlore.dev>
In-Reply-To: <411709@nixpkgs.nixlore.dev>
References: <411709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411709#issuecomment-2916804988
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also considering that people grow a habit out of merging a failed CI check (it's the cherry-pick job, I checked it, all good). Next time, maybe two jobs fail, but they didn't realize. Or maybe it's a different job. People should ideally only merge all-green PRs, makes them more aware of when things are actually broken.

I briefly wondered whether the GitHub App, which posts the comment, could "Request Changes" on the PR with the comment. Not sure whether that would work and whether GitHub Actions would consider it "blocking". If that was the case, the comment could have a little howto as "if you're ok with this diff, you can discard the request for changes by clicking here and there". This would essentially become a **mandatory** checkbox!

I'll play around with that a bit :D
