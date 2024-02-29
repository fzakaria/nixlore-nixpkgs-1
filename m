From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: fix mingw regression
Date: Thu, 29 Feb 2024 22:29:37 +0000
Message-ID: <292137.c1972079901@nixpkgs.nixlore.dev>
In-Reply-To: <292137@nixpkgs.nixlore.dev>
References: <292137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292137#issuecomment-1972079901
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sorry if this questioning is frustrating but I am still not 100% sure what I am supposed to be doing. Are you saying look for a patch file they have posted and do something like fetchpatch? Are you saying to create my own patch file that more closely follows the fix they made `#define mkdir(name,mode) _mkdir(name)`?
> 
> If upstream has a fix in their repo / mailing list, why not follow theirs. I'd be happy to merge the PR if the patch in https://lists.nongnu.org/archive/html/lzip-bug/2024-02/msg00015.html works.
> 
> No need to fetchpatch, just replace the contents in `mingw-mkdir-one-argument.patch`.

Tried testing the new release candidates with the update and I still got the build error.
