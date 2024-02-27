From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Tue, 27 Feb 2024 08:22:41 +0000
Message-ID: <290808.c1966014287@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1966014287
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR was motivated by issue #290341 ("Corretto build fails on macos"). Corretto was originally added (by me) in PR #263736 ( follow-up was #272226, [Corretto is Amazon's Java distribution](https://aws.amazon.com/corretto/)). It seems that that the original PR never went through ofBorg's testing of the compilation on Darwin (at least I can't see anything in the PR Conversation).

As indicated, #263736 also failed to build on darwin: https://github.com/NixOS/nixpkgs/runs/18953283987

I guess the reviewers just ignored the neutral checks...

> Currently, Corretto can't build on Darwin. I do not have access to a Mac so I can't work in this. I suspect the `buildPhase` might be okay (now) but `installPhase` not.

The build phase is not OK: https://github.com/NixOS/nixpkgs/pull/290808/checks?check_run_id=22019011776
