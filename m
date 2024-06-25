From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: fix regressions with 0.20.4
Date: Tue, 25 Jun 2024 23:52:23 +0000
Message-ID: <319836.c2190220936@nixpkgs.nixlore.dev>
In-Reply-To: <319836@nixpkgs.nixlore.dev>
References: <319836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319836#issuecomment-2190220936
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it hasn't been merged yet I've updated the last patch to not show the warning all the time (the quick&dirty show with -v has been replaced with a more proper "show on error" that I've sent upstream)

Also updated file names along the way so that's done, but the patch files will go away with the 0.21.1 update anyway... 3/5 are already merged there and the other two will be updated to fetchpatch.
The problem is that they ran clang format between 0.20 and 0.21 so none of the patches apply directly and I had to make it files specific to 0.20...

Anyway, if this doesn't get in I can't open the update PR, so will poke the discourse ready for merge thread tomorrow when I have a minute
