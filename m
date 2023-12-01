From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Resolve mktemp and rm path before resetting $PATH
Date: Fri, 01 Dec 2023 01:46:32 +0000
Message-ID: <271159.c1835278002@nixpkgs.nixlore.dev>
In-Reply-To: <271159@nixpkgs.nixlore.dev>
References: <271159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271159#issuecomment-1835278002
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that any change in the wrapper requires massive rebuilds.

Yes.

I have a PR which will help with that, a lot, and also provide a cleaner way to implement your solution, by using `${buildPackages.coreutils}/bin/mktemp` to lock the path.  Please stand by.
