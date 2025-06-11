From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 19:44:40 +0000
Message-ID: <415695.c2963961208@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2963961208
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'd expect to see browser PRs posted there

I did post my librewolf updates in there, and getting those merged was not an issue. it happened within a few hours each time. Indeed, getting the merge is not the problem.

> nobody has the free time, interest, and package-specific expertise

This is indeed the problem, and a bot won't fix lack of maintainers. Sure we can automate the bump, but that is the easy part. The hard part is verifying security issues have been addressed, verifying patches, looking at upstream changes (especially with forks, corroborating fork history with upstream upstream history is a good idea to not accidentially package "rogue forks"!). These things are *incredibly* hard to automate. While i won't argue against trying to automate better test suites, this problem would not be specific for browsers.

The point of a committer (and why the commit bit is kept behind a gate!) is trust. Trust in the committer to do due diligence, and take responsibility (especially when things go wrong). It is important to let people freely chose what responsibilities they commit to. Forcing this task on existing browser maintainers is not sustainable, while the gain of trust of "forcefully assigning" committers to browsers they don't maintain is minimal (if not detrimental).

@JohnRTitor if you yourself wanted to take that responsibility, then noone would have stopped you (i think). But it is hypocritical to expect other people will volunteer to take responsibility for packages they do not care about and thus will not notice problems during daily use. We have plenty of questionable packages, cleaning that up (or adopting some) is a tall order, and browsers are among the most dangerous to have in a bad state. But the answer ultimately will be removing the mess or finding actually motivated people with an interest in the project, not trying to force existing volunteers to just do more work.
