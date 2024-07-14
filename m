From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nc4nix: 0-unstable-2024-03-01 -> 0-unstable-2024-05-24; nextcloudPackages: update
Date: Sun, 14 Jul 2024 05:13:25 +0000
Message-ID: <326442.c2227198818@nixpkgs.nixlore.dev>
In-Reply-To: <326442@nixpkgs.nixlore.dev>
References: <326442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326442#issuecomment-2227198818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But it's not. The hashes aren't the same.
> 
> Upstream nc4nix uses `fetchurl`, which does not uncompress the file, while nixpkgs uses `fetchzip`, which does. So the hashes are going to be different, but you aren't going to notice that when you already had the zip file in the store because you used upstream nc4nix.

That doesn't excuse @onny merging this without testing.
