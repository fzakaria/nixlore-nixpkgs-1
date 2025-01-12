From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arti: cleanup
Date: Sun, 12 Jan 2025 00:23:28 +0000
Message-ID: <372740.c2585492629@nixpkgs.nixlore.dev>
In-Reply-To: <372740@nixpkgs.nixlore.dev>
References: <372740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372740#issuecomment-2585492629
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Is there going to be a backport soon of arti?
> > 
> > 
> > `arti` is already available on `nixos-24.11`. What do you mean by "backport" ?
> 
> Yes, but it hasn't been updated since 1.2 and the latest is 1.3. What I mean is there going to be manual backport to update arti?

Unfortunately, we can't backport breaking changes. See https://github.com/NixOS/nixpkgs/pull/352881#issuecomment-2470371502.
