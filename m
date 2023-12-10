From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Sun, 10 Dec 2023 16:58:39 +0000
Message-ID: <273220.c1849020405@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1849020405
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Just from a purely technical standpoint, this PR isn't ready to be merged.
> > > 
> > > 
> > > Furthermore, the top of the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/109400fa0169a6d3bb3570e97a454aaf7db2b59e/CONTRIBUTING.md#contributing-to-nixpkgs) links to [discourse.nixos.org/t/about-the-patches-category/477](https://discourse.nixos.org/t/about-the-patches-category/477) for how to contribute without a GitHub account. This would also have to be updated.
> > 
> > 
> > This doesn't remove contributing without a GitHub account, this removes maintaining without a GitHub account.
> 
> Well, yesterday you were stating that sufficiently complex contributions should come with the the willingness to join maintenance ([#273146 (comment)](https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1848780888)). So it seems that the level of contribution without consenting will be rather limited.
> 
> Could you elaborate on what role you had in mind for the (to-be-degraded) second class contributors like me, so I can plan my resources accordingly?

Yes, I was stating that if you are planning to do some amount of complex contributions, you should join maintenance and currently our platform is GitHub (people have tried in the past to move away from it, and we discovered that nothing out there has the scale for nixpkgs, albeit except Gerrit, which comes with another set of issues, namely UX, unsolved at the moment).

Joining maintenance means that you participate in the same platform, and you decrease the amount of work you impose on your co-maintainers and the other people participating in this **social project**. I know it's annoying to participate in a project that's not exactly to your taste when it comes to platform choices, etc.

But there's only so much a collective can handle at a time, and we decided to put GitHub on the backburner for the time being, in the meantime, I advocated and continue to advocate to have copies of our data from GitHub to prepare ourselves for any move if we need to do it. 

Imposing right now more than that seems to me problematic because it will push the churn and the load on your co-maintainers, I am tired of seeing people burning out in nixpkgs because I see a few groups of people doing a lot of work, sometimes, the work of others and anything that makes it harder for them makes me annoyed at myself for doing nothing for them. 

So, to clarify again, I am not interested into making you a second class contributor, as much as I don't wish to make people who want to run NixOS without systemd, second-class contributors. I fear that if you go down that road, and you want to take active roles in maintenance, it is my understanding that you may end up causing some trouble to the maintainer community. I may be wrong on that, though I wish we would not open the Pandora box on this because there's enough work to do.

Furthermore, I would rather see that we explore how to move away from GitHub, expand the knobs to ping people using Matrix, etc. and then we can render things optional, etc. once our tooling are adequate. I understand this idea is not shared.
