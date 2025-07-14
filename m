From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 15:43:15 +0000
Message-ID: <425040.c3070067750@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3070067750
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, FWIW:

> If people are going to raise such request for your NGI projects, what's wrong with a github issue with proper template to initiate the work dialog to track progress and possibly reduce duplicated effort on some works?

I think it’s worth remembering that Nixpkgs is a loosely‐organized volunteer project. There is no central organization that your requests go to, or defined participants in such a dialogue. It’s all just people scratching their own itches. Nixpkgs is nothing without users, of course, but it’s a project driven by its maintainers. If you want to help drive development and bring some functionality you’d find valuable, we’re happy to help people get involved. But there’s no *process* where you put package requests in and the project makes a decision about whether to prioritize the work and who to assign it to. Giving the impression that there is just results in disappointed requesters and contributors, and misrepresents how the priorities of a contributor‐driven project are inevitably structured.

> The package request should never be a checklist-driven development for people to race to close as many as those requests to win a contest in the first place. Nobody has obligation to packages those packages and become a maintainer at first place only if they want to.

…and this is an example of the disappointment resulting from that misrepresentation: people *have* in fact gone through package requests to try and systematically package a bunch of them, and it’s led to PRs that either get closed without merged or reverted for being low‐quality. It’s hard to blame the contributors who do this, because triaging issues and trying to resolve them is meant to be prosocial behaviour and a valuable contribution to a FOSS project. Issues work best when they are exactly the things for which checklist‐driven development is a good idea; tracking package requests as issues suggests that this behaviour is desirable, and it naturally happened.

With feature requests for existing subsystems, this is less of an issue, because there is a clear set of maintainers to participate and make the decision one way or another. Nobody is going through pages of low‐detail package requests and closing them when they wouldn’t be a good idea to package – especially since often whether something is a good idea to package or not depends precisely on whether a maintainer is independently interested in taking care of it.
