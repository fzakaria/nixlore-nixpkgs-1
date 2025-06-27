From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devenv
Date: Fri, 27 Jun 2025 18:27:02 +0000
Message-ID: <420134.c3014023944@nixpkgs.nixlore.dev>
In-Reply-To: <420134@nixpkgs.nixlore.dev>
References: <420134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420134#issuecomment-3014023944
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I have to admit that it's quite ironic that my commit access was removed because I merged a PR that fixed a critical flaw in the package _too fast_ and now a month later devenv package is broken :) I hope nixpkgs committer team is happy :)
> > 
> > Are you referring to you re-enabling telemetry in devenv when you say you fixed a critical flaw?
> > 
> > If so - that sounds disingenuous. Why would telemetry being disabled be considered a critical flaw? It doesn't affect the functionality of the package from the user's perspective, does it?
> 
> It had nothing to do with telemetry. (We have removed that feature from devenv and is part of devenv-generate package since a few days after the release.)

Then I guess it's worth mentioning for context that you insta-merged a PR re-enabling telemetry by default, which is probably one of the reasons why your committer status was revoked.

https://github.com/NixOS/nixpkgs/pull/381981
