From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Tue, 05 Dec 2023 20:20:28 +0000
Message-ID: <269356.c1841554065@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1841554065
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing a toplevel `tests` would make me think all of Nixpkgs tests are in there.

That's the point: all tests should be accessed via that entry point, and only that entry point.

Of course tests can pull in things that aren't under that directory, just like `lib/tests` and `pkgs/test` already pull in things that aren't under those directories.
