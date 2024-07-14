From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nc4nix: 0-unstable-2024-03-01 -> 0-unstable-2024-05-24; nextcloudPackages: update
Date: Sun, 14 Jul 2024 04:55:16 +0000
Message-ID: <326442.c2227195831@nixpkgs.nixlore.dev>
In-Reply-To: <326442@nixpkgs.nixlore.dev>
References: <326442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326442#issuecomment-2227195831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This causes no rebuilds of the derivations besides those that are updated.
> > 
> > 
> > Quite the opposite. It causes everything to fail to build. How was this not even tested??
> 
> Testing does not help for FODs when the thing with the specified hash (in this case, the zip file fetched by upstream nc4nix) is already in the store.

But it's not. The hashes aren't the same.
