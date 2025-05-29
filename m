From: "BlockListed" <BlockListed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 11:50:38 +0000
Message-ID: <411882.c2919167444@nixpkgs.nixlore.dev>
In-Reply-To: <411882@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#issuecomment-2919167444
X-GitHub-Login: BlockListed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out the package also needs cython to be added, so I did that.
During testing I also discovered that printrun doesn't fully function with pyglet 2
and instead wants 1.5, but I don't know if/how you could switch the version,
since the current version of nixpkgs only provides 2. However all the essential
functionality works with pyglet 2, so we could just leave it like this.

PS: am I supposed to squash my commits before the merge?
