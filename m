From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 17:12:53 +0000
Message-ID: <425040.c3070334039@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3070334039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#419502](https://github.com/NixOS/nixpkgs/issues/419502) In this issue for example, people have meaningful conversation and linked pr etc.

I wouldn’t consider this to be a great outcome: @TomaSajt went above and beyond to help the requester to package and maintain it themselves, but they understandably didn’t feel up to the task. Then a PR was opened which started as a near‐identical copy‐paste of the expression Toma posted. The user who opened that PR has opened many PRs to add new packages while linking to package request issues. So I fear that they have no inherent interest or expertise in the package, and won’t be able to adequately maintain the expression they copied. That’s exactly the kind of checklist‐driven development that leads to badly maintained packages and contributed to the removal of the template.

> [#419794](https://github.com/NixOS/nixpkgs/issues/419794) Someone mentioned working on it and open a PR soon, so there's chance to reduce duplicated effort.

It seems they were likely working on the PR before the issue was opened (as less than two hours passed between the issue and the comment), so if anyone else was already working on one too the effort wouldn’t have been deduplicated, and the PR draft serves the same purpose of centralizing effort. It’s of course a great idea for people working on packaging non‐trivial applications to open a draft early. It was also discussed in the PR removing the template that making an issue to track an active effort to package some tricky software is acceptable, and can be done by contributors working on that effort without any need for a template (especially given that most of the fields in the template aren’t useful for this purpose). That’s quite distinct from a package request.

> [#425013](https://github.com/NixOS/nixpkgs/issues/425013) My another example, although I don't have capability raise and package and maintain it myself in Nixpkgs, I raised this request and did some research for future maintianers. Also people vote on it for wanting the same package.

The same argument I gave for the general case applies: if someone is capable of maintaining this software in Nixpkgs, and interested enough in it to do so, then they will do so regardless of a request. If someone packages it despite not understanding or caring about it, the result will be a bad package that takes up resources in Nixpkgs without delivering the desired benefit to users. This is true regardless of how many users vote; votes don’t lead to maintenance.

So the only way having this request helps is if a qualified maintainer sees this issue, develops an interest in the software that they didn’t previously have, and thereby *becomes* the maintainer who would package it regardless of a request. I’m not saying this never happens, but it is certainly not the common case, and it’s not really what our GitHub issue tracker is for. Having thousands of open package request issues isn’t an effective way to help active Nixpkgs maintainers find out about software they might be interested in, and doesn’t map to the expectations of users or contributors around these issues.

The PR to remove the template was not controversial at all among active committers because anyone who actively triages PRs has seen the problematic dynamic created by package requests. Ultimately, GitHub is there to serve contributors, rather than as a forum for users, so that’s the consensus that matters. But this isn’t an anti‐user sentiment: having GitHub serve contributors well is what helps contributors make Nixpkgs better for users, and packaging software they’re interested in is one of the best ways for users to become contributors. I think the disconnect here is just symptomatic of many users having really different ideas about how Nixpkgs development works than the reality.
