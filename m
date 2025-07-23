From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Omnissa Horizon Client
Date: Wed, 23 Jul 2025 07:19:15 +0000
Message-ID: <370931.c3106212439@nixpkgs.nixlore.dev>
In-Reply-To: <370931@nixpkgs.nixlore.dev>
References: <370931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370931#issuecomment-3106212439
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm not mistaken it should work in 25.05 without the libxml workaround, but it should for sure work WITH it. I'll check that tonight.
> 
> Also from what I understand, it would be fine to backport the NEW package, but not the deprecation of the old one, correct?

Good point, could've though of that. In https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions it says:

> The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations. Here are some examples of changes that are okay to backport: (...)

As the PR not only updates but also deprecates the old one I don't think it's fit for backporting.
