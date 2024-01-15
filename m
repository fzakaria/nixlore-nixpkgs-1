From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.echo: 0.62 -> 0.63, nginxModules.lua: 0.10.22 -> 0.10.26
Date: Mon, 15 Jan 2024 16:59:36 +0000
Message-ID: <277450.c1892520271@nixpkgs.nixlore.dev>
In-Reply-To: <277450@nixpkgs.nixlore.dev>
References: <277450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277450#issuecomment-1892520271
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No PR message, absolutely no diff in the commit messages, nothing.
> > Sandro, I hate to say that, but it makes me very confused about whether the feedback that other committers provided to you is taken into consideration or not.
> 
> I thought I wrote at least some short description, not sure if GitHub ate that after a refresh or I my brain is hallucinating things like ChatGPT. Sorry, about that.
> 
> Breaking old habits is not always easy and sometimes things still slip by and I don't recognise that I missed some thing when I take a second look at the changes before opening the PR. I think I just need some more time to get used to it and a friendly reminder when I forget it again is certainly helpful.
> 
> I certainly do not want to waste your time or was that ever my intention.

Thank you for clarifying this, I trust you.

> 
> > [`master`/pkgs/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2024-01-15T14%3A42%3A13Z#commit-conventions)
> > This is what we write in our conventions: link to release notes. This is missing. Usually, maintainers are expected to share release notes, show they read release notes, took a note of what could go wrong and inform people accordingly. If no release notes are available, diff links are acceptable. Without such links, this review becomes annoying because I have to go look for it myself.
> 
> I would appreciate it, if that section could get expanded to include clear wording that links to release notes, news, docs, diffs, etc must be included. Right now you kinda need to know it, to know it.

Got it, I will send a PR to expand on this.

> I've slightly changed the package definition to allow nix-update to auto generated the diff links in the commit trailer. I hope that is enough and a pattern we can agree on to make updates to those packages easier.

Agreed.
