From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 22:35:45 +0000
Message-ID: <340663.c2351816269@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#issuecomment-2351816269
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I wanted in the past is, that I can get reminded about something in a week to merge or close it. A bit like manual stale bot.

That's an interesting proposal. I've been thinking about a customized timer/reminder for personal use as well, time and again.

How would you like to consume such a timer/reminder?

- background service in your `~/.xprofile`, pushing desktop notifications?
- webservice pushing browser notifications?
- just adding/managing entries to your calendar?

And how would you like to control it?

- auto-scanning your github activity?
- explicitly, via cli / zenity / web interface?

> Other than that I think the easiest to automate and most annoying tasks is in the linting area where people do the wrong patterns. nixf but for buildPythonPackage or missing meta, etc.

How do you think this could be done? The script scanning PRs and running linters on the trees?

There seem to be already some checks for this, e.g. on this PR r/n https://github.com/NixOS/nixpkgs/actions/runs/10765737828/job/29850419122?pr=340663#step:6:91

Do you think it's sufficient to scan PRs for exisiting check results, or are you looking to support reviewers with running linters themselves, or are you looking to have new linters implemented / make it easier to implement custom linters?

Just for me to play around with: How would I lint a `buildPythonPackage` right now?
