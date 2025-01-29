From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-gg: init at 0.1.1
Date: Wed, 29 Jan 2025 08:10:43 +0000
Message-ID: <374196.c2620947852@nixpkgs.nixlore.dev>
In-Reply-To: <374196@nixpkgs.nixlore.dev>
References: <374196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374196#issuecomment-2620947852
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this package going to be used by more than a couple people?
> > IMO projects this small and this recent should not be part of nixpkgs yet. Until there's a demand by other people to have this in nixpkgs I think you should wait.
> > This review is not blocking: if someone else has a different opinion, then fine, they can merge it if they want to.
> 
> I disagree. If nixpkgs is going to be the largest and most up-to-date package repository in the world, that means having packages that few people use.

I would agree with @TomaSajt on this. I do not want to sound harsh, but if the only thing that this package does is printing a message if `cargo` succeeds, I would argue that it is useless.
Adding packages to nixpkgs is not 100% free. It takes compute resources to build and update, maintainer time to fix and well... maintain.
While I agree with you @ethancedwards8 that we should accept most packages, we must have some (minimal) criteria. According to me, this package is not suitable/worth to being added.

Now, if some other committer disagrees and is willing to merge this PR, this is fine by me and I won't block it further.

EDIT (PS):
This looks like your own package. If you legitimately want to use it, you can always vendor the derivation in your config. This is the cool part of nix: you can seamlessly package whatever you want locally.
