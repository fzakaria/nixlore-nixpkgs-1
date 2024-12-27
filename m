From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distribution: 3.0.0-rc.1 -> 3.0.0-rc.2
Date: Fri, 27 Dec 2024 18:52:42 +0000
Message-ID: <366219.c2563951317@nixpkgs.nixlore.dev>
In-Reply-To: <366219@nixpkgs.nixlore.dev>
References: <366219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366219#issuecomment-2563951317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Add `__darwinAllowLocalNetworking = true;` after `checkFlags`. This will maybe fix the darwin failure.
> 
> @GaetanLepage Hm, that doesn't seem to work, at least not in my macos VM using nix v2.25.3.
> 
> I read a bit through [NixOS/nix#11270](https://github.com/NixOS/nix/pull/11270) but I'm not sure whether this should be working with IPv6 and automatic port assignment.

Well, apparently, it builds fine in the builder.
