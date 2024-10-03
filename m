From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Thu, 03 Oct 2024 10:53:41 +0000
Message-ID: <345659.c2391112182@nixpkgs.nixlore.dev>
In-Reply-To: <345659@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#issuecomment-2391112182
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

On my side, I don't work on macOS, therefore it's very difficult to propose a working solution for this architecture. I wish it could have been something trivial, but when patches from another distribution are involved, we need to modify those patches for macOS and that's a bit more complex.

I don't mind not merging it ASAP, it can wait until you have a bit of time, no worries.

To fasten the process, we could simply merge it and have some other maintainer to take over to add proper support for macOS.

I let you decide in the end.
