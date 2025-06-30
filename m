From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Mon, 30 Jun 2025 17:23:28 +0000
Message-ID: <414847.r2972081840@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#pullrequestreview-2972081840
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes LGTM in general, nice work.

There is a lot of explanation in comments in this PR - some of which could have well put into *commit messages*  as well. You already have split a lot, so you can also add explanation - which helps massively when reviewing commit-by-commit, when later trying to understand the commit history, etc.

As suggestions for future contributions:
- I think some of the early commits can easily be grouped as "improving meta" or so, they don't need to be split into separate commits. Squashing those wouldn't make reviewing any harder and wouldn't make the history any less clear. In fact, it would probably make both easier/better.
- The `vintagestory: set mesa_glthread=true by default` commit could really have taken a bit of explanation in the commit message. *Why* did you make that change? Entirely unclear from the commit history alone.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
