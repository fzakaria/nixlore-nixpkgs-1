From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sun, 06 Dec 2026 00:02:53 +0000
Message-ID: <595331.c7448037734@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#issuecomment-7448037734
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206000253.c4EoF9nQ0m2CV0r87O4I2wUgu2LXzy6KitnApBQ_-jw@z>

> > A proper rust crate with a lockfile, so we don't have to package all of them one by one
> 
> I thought distros like to package deps one-by-one and the combined crate would violate policies

They have tooling for traversing the dependency graph to automatically convert the top level Cargo.lock into individual spec files I think, doesn't matter if it's a single one or a "combined" ones, like really there's nothing special with the "combined" one.
