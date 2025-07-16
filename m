From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Wed, 16 Jul 2025 16:53:49 +0000
Message-ID: <359718.c3079447336@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#issuecomment-3079447336
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how I'd move forward:
1. Review each of the packages this adds (other than crewai). Some of them now exist and can be removed from this PR. The remaining ones should be filed as individual PRs (`python3Packages.foo: init at 3.14.159`)
2. Rebase this PR onto `master` and deal with any conflicts

Alternately, close this and start a series of new PRs (`init` any missing dependencies in single PRs, then this as a single PR.) Small PRs tend to be reviewed quicker than big ones.
