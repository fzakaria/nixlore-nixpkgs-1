From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: move to openexr_3
Date: Wed, 22 Jan 2025 10:15:37 +0000
Message-ID: <375163.c2606825606@nixpkgs.nixlore.dev>
In-Reply-To: <375163@nixpkgs.nixlore.dev>
References: <375163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375163#issuecomment-2606825606
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should we be moving on #367406?
> 
> Yeah, I kinda started to split it in multiple patches because it makes things easier to test and we cannot update `openexr` alias on stable. `openexr_2` is still a bit too big to be tagged with `knownVulnerabilities`, it will break a bunch of things including pretty standard desktop environment.

:+1: I'm the author or https://github.com/NixOS/nixpkgs/pull/367406 and I've started to do the same for other packages. As long as we tag this PR, we'll be able to track things down. Once everything is switched, I'll rebase with just the alias removal.
