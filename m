From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] undbx: init at 0.22-unstable-2019-02-11
Date: Sun, 03 Mar 2024 15:21:42 +0000
Message-ID: <292944.c1975195544@nixpkgs.nixlore.dev>
In-Reply-To: <292944@nixpkgs.nixlore.dev>
References: <292944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292944#issuecomment-1975195544
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > ` > substituteStream(): ERROR: Invalid command line argument: --replace-fail`
> > 
> > 
> > Strange... `--replace-fail` should be correct
> 
> It's only available on master, not release-23.11

I guess I cannot edit this PR... Otherise I could replace it by `--replace`...
