From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Wed, 24 Sep 2025 13:46:46 +0000
Message-ID: <410730.c3328554050@nixpkgs.nixlore.dev>
In-Reply-To: <410730@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#issuecomment-3328554050
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will note that:
> 
> (this didn't catch my eye before) nvme-rs is developed by the PR author himself, which isn't necessarily a bad thing, but the amount of people that use this package is concerning. https://github.com/liberodark/nvme-rs
> 
> Nixpkgs should not try to incorporate all packages in existence, as that only leads to maintenance hell.
> 
> Also please see [Nixpkgs guide to adding a package](https://github.com/NixOS/nixpkgs/tree/c65a2a6cd2b3c99440c64e58346c19b16eaa0c5b/pkgs#quick-start-to-adding-a-package) and the section "How realistic is it that it will be used by other people?"
> 
> CC @Sigmanificient who merged the PR (#410530) for adding the package.

Hi,

Thank you very much for taking the time to review this.
Exactly, this stems from a specific and modern need.
And the packages are maintained by myself.
More context:
"I later learned that this was more complicated; two other PRs that I made for equally specific needs are in draft form so as not to merge them.
Because I later learned that it poses a problem to add packages that are made by myself and too recent."
So yes, this package was merged.
If it's a problem, let me know and I can remove it.
Even if hundreds of servers use it, my goal is not, as some people think, to advertise or anything else.
I use the nix ecosystem extensively and I appreciate being able to contribute to it with my packages.

Best Regards
