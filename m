From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: add missing wayland-scanner dependency
Date: Wed, 04 Sep 2024 15:34:35 +0000
Message-ID: <339552.c2329392911@nixpkgs.nixlore.dev>
In-Reply-To: <339552@nixpkgs.nixlore.dev>
References: <339552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339552#issuecomment-2329392911
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > trace: evaluation warning: The package set `androidndkPkgs_23b` has been renamed to `androidndkPkgs_23`.
> 
> Eval on master is broken, this needs to be fixed first, and the PR rebased on top of it.

It's not, and rebase shouldn't be needed
Also the "trace" message is simply a trace, the error was elsewhere
