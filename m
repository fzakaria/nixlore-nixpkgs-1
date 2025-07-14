From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper channel for requesting new packages?
Date: Mon, 14 Jul 2025 14:24:41 +0000
Message-ID: <425040.c3069809466@nixpkgs.nixlore.dev>
In-Reply-To: <425040@nixpkgs.nixlore.dev>
References: <425040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425040#issuecomment-3069809466
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have the opinion I had previously: the best way to get a new package in Nixpkgs is to package and maintain it yourself (something many contributors are happy to help with), and it’s not beneficial to the project for people to do checklist‐driven development by making drive‐by PRs for packages one person requested that inevitably go unmaintained due to lack of maintenance interest.

There’s just not a huge amount of people with the free time to take on new packages that they’re not otherwise interested in, learn about the software sufficiently to be able to package and test it well, and keep them maintained over time. So as others say, having a formalized package request form provides the illusion of a service that a volunteer project with limited maintainer energy cannot provide, and leads to bad experiences for contributors when they file a PR to close a package request issue and get the feedback that the package does not seem like one we would want to carry. Nixpkgs already has very lax inclusion standards, but packaging every single piece of software ever written isn’t a goal and it’ll never be “complete”, and in the limit package requests that can be opened by one user and remain open forever become just that: a list of all conceivable software.

Still, I think such requests are still on topic for the NixOS Discourse, even though there’s no guarantee they’ll be filled. People sometimes offer bounties for packaging work there, which still doesn’t mean that the results will necessarily ship in Nixpkgs or be reliably maintained, but does incentivize the initial packaging. A maintainer becoming independently genuinely interested in some software in response to a request and deciding to take it up and use it is a good outcome. But it’s not usually the dynamic we’ve seen in response to package requests, and not tracking them as issues makes it more clear that checking off everything on the list is not a project goal.
