From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 02:40:08 +0000
Message-ID: <317772.c2157087546@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2157087546
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > 
> > 
> > 
> > I'm not worried about CI, that won't be a problem for it. I'm worried about people doing something like `nix build github:NixOS/nixpkgs/nixos-24.05#htmlDocs.nixpkgsManual`
> 
> Is it possible to edit a backport PR? We could always revert the specific change and then let people change to the new way with the next NixOS release.

Committers have such powers, but I would just do a manual cherry-pick backport.
