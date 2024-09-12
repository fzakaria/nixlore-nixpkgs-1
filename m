From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: set vm.overcommit_memory using mkDefault
Date: Thu, 12 Sep 2024 08:58:21 +0000
Message-ID: <340238.c2345680025@nixpkgs.nixlore.dev>
In-Reply-To: <340238@nixpkgs.nixlore.dev>
References: <340238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340238#issuecomment-2345680025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this need to be a custom type instead of oneOf [ bool str int (enum [ null ]) ]?
>
> Ideally just use that type, but otherwise try with mergeEqualOption.

I don't think so. In https://github.com/NixOS/nixpkgs/commit/d8b21c22245af2d6a6582df3290921ac5ca26235 it was tried to hack around attrsOf not properly merging. Like with other modules (eg knot) we should replace it with submodule.
