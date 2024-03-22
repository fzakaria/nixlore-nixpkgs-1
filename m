From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 22 Mar 2024 16:01:26 +0000
Message-ID: <293838.c2015409210@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2015409210
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed all fetchers are underdocumented, and [the chapter about fetchers](https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers) says nothing about meta attributes from src

well maybe they should

> Example: that person hit by a transient value only reachable by ofborg-eval recursing for derivations.

you seem to think that error is much more severe than it is.

the only thing it caused was a CI failure.  it did not cause any package to actually stop working.

> Is this an argument for progressive degradation and uselessness of meta (including to pinging maintainers that didn't touch their forks for years) or for tool-assisted sprints fixing this issue?

i'm sorry, how does adding more data to `meta` make it useless?

i would argue that having a meta field that isn't set by any package would be much more useless.

not having the field at all is the most useless of all.

or would you rather i changed 10 thousand lines instead of 10?  because that's what would be required if the field has no default.

> including to pinging maintainers that didn't touch their forks for years

how is that relevant here?
