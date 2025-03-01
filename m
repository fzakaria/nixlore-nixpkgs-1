From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support fixed-point arguments via lib.extendMkDerivation
Date: Sat, 01 Mar 2025 21:32:21 +0000
Message-ID: <382550.c2692429485@nixpkgs.nixlore.dev>
In-Reply-To: <382550@nixpkgs.nixlore.dev>
References: <382550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382550#issuecomment-2692429485
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question was motivated by a specific backport.

That sounds like a good evidence supporting the backport.

> But I get that backporting this would require a significant effort.
> It is fine not doing it.

The PRs needed for this to get backported include:
- #234651
- #384345
- This PR

And the reformatting commits should be re-do manually by running the corresponding versions of nixfmt instead of direct cherry-picking to avoid bringing unwanted changes to the release branch.

IMO, the technical part is not very challenging. Maybe we could start from #234651 and see how the library people would think about it.
