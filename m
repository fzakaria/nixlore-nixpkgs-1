From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 12:53:59 +0000
Message-ID: <381862.c2659270449@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2659270449
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one thing I like about working with nixpkgs is that I have a single repository to look at. A single PR to file. A single Hydra jobset to configure (for larger stuff such as glibc updates).
> 
> A bit more context on that: https://discourse.nixos.org/t/contributor-retention/12412/42
> 
> Granted, `lib` may be the one thing we could rip out. But whenever I see discussions about the monorepo, the motivation is to not only remove lib, but to split everything into smaller parts (flake or whatever else) which is why I'm pretty wary of these proposals.
> 
> Wouldn't it be another option to explore tooling like https://josh-project.github.io/josh/faq.html ? AFAIU this would provide both the monorepo experience to maintainers and the polyrepo experience to consumers. Because I fully agree with the motivation from a consumer & contributor perspective, to not fetch a full nixpkgs tarball or to not clone all of nixpkgs when becoming a contributor[1] that only cares about a specific subsystem.
> 
> However, as a maintainer I must say that I'm afraid that this will make it harder for me to contribute to nixpkgs in the long run.
> 
> [1] In fact, my nixpkgs checkout is part of my backup and when I get a new machine, I restore it from the backup because I'm not patient enough to wait for a clone.

I think we should explore Josh more closely, never heard of it before, but it seems great.
