From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devenv
Date: Fri, 27 Jun 2025 18:29:49 +0000
Message-ID: <420134.c3014029757@nixpkgs.nixlore.dev>
In-Reply-To: <420134@nixpkgs.nixlore.dev>
References: <420134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420134#issuecomment-3014029757
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > I have to admit that it's quite ironic that my commit access was removed because I merged a PR that fixed a critical flaw in the package _too fast_ and now a month later devenv package is broken :) I hope nixpkgs committer team is happy :)
> > > 
> > > 
> > > Are you referring to you re-enabling telemetry in devenv when you say you fixed a critical flaw?
> > > If so - that sounds disingenuous. Why would telemetry being disabled be considered a critical flaw? It doesn't affect the functionality of the package from the user's perspective, does it?
> > 
> > 
> > It had nothing to do with telemetry. (We have removed that feature from devenv and is part of devenv-generate package since a few days after the release.)
> 
> Then I guess it's worth mentioning for context that you insta-merged a PR re-enabling telemetry by default, which is probably one of the reasons why your committer status was revoked.
> 
> [#381981](https://github.com/NixOS/nixpkgs/pull/381981)

1. This is not the reason stated why my commit was revoked.

2. I am the author and maintainer of the package, that change was merged without my input at all - and [the author of commit agreed that wasn't following the correct workflow](https://github.com/NixOS/nixpkgs/pull/381817#issuecomment-2658749089).

3. We have reverted the telemetry in `devenv` itself.

Now please tell me, what else can we do? Clearly the solution is to make it harder to maintain software I wrote.
