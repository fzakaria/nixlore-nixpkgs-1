From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sourcehut,sourcehut.*,nixosTests.sourcehut: drop
Date: Sun, 29 Jun 2025 16:43:47 +0000
Message-ID: <417025.c3016850236@nixpkgs.nixlore.dev>
In-Reply-To: <417025@nixpkgs.nixlore.dev>
References: <417025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417025#issuecomment-3016850236
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks @nessdoor for responding :)

It's been a month since https://github.com/NixOS/nixpkgs/pull/404203#issuecomment-2914648175 and I am honestly a bit upset that @christoph-heiss, the other maintainer, hasn't responded yet.

I honestly don't have much confidence that nixpkgs would be able to maintain a stack as big, complex and fragile as Sourcehut with only one or two maintainers with varying commitment.
Being away for a few months is fine, but this goes deeper than that. This is far from the first time Sourcehut has been broken for months with no maintainer in sight. And not just some runtime errors, but literally failing to compile for months at a time. I also worry about the lack of timely security updates and how that interacts with our stable releases, because only ever the latest Sourcehut is officially supported.

Compare that to, I don't know, GitLab and how that is maintained in nixpkgs.

I also get that you would like to rewrite the module from scratch, but I don't see how that would solve all the other issues.
So no, I don't think it's worth the effort, at least not in nixpkgs. If there are, as you call it, hardcore Sourcehut fans in our community, I am sure they can get together, maintain Sourcehut out of tree, prove that they are able to maintain it well for some period of time, and then we can reconsider all of this. Until then, I am of the opinion that we should drop this.

This is currently a partially broken module, compilation will likely break in a month or two due to some staging cycle for who knows how long, and many components of Sourcehut are once again already multiple upstream releases behind.

And nonetheless, thank you for all the work you put into this over the past years!

I will give this another week and then go ahead and merge this removal, unless someone is actively blocking this by then.
