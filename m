From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shark: fix build with boost187
Date: Fri, 07 Feb 2025 06:13:05 +0000
Message-ID: <379790.c2642032795@nixpkgs.nixlore.dev>
In-Reply-To: <379790@nixpkgs.nixlore.dev>
References: <379790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379790#issuecomment-2642032795
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> will it make sense to fix the boost version to 1.86.0 ?

I believe pinning to a specific version of a library that does not explicitly support multi-versioning at runtime it not something that should be done in libraries, no matter how obscure they are.

We can fix `otb` in another PR, I believe support for current boost has already been merged upstream, but swig is giving me trouble.
