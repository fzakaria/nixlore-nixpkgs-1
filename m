From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Thu, 20 Feb 2025 05:37:05 +0000
Message-ID: <380312.c2670511661@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#issuecomment-2670511661
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Nothing to test at the moment, it's a setup hook. I will follow up with more PRs in the `cosmic-*` packages to use the `libcosmicAppHook` once this PR is merged.
> 
> Any plans for the module portion of it as well?

Yes, I'll reuse the bits (and feedback) from #369113. A bit occupied by work, should send it by the end of this week.

Edit: I plan to upstream just a basic module that simply allows you to enable the greeter + DE and not much else so that should be good enough for testing the state of packages too.
