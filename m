From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.28.2 -> 0.29.0
Date: Thu, 08 May 2025 07:08:34 +0000
Message-ID: <405006.c2862010701@nixpkgs.nixlore.dev>
In-Reply-To: <405006@nixpkgs.nixlore.dev>
References: <405006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405006#issuecomment-2862010701
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the [packaging changes](https://github.com/jj-vcs/jj/blob/v0.29.0/CHANGELOG.md#packaging-changes-1) effect the nixpkg?

No, because we never actually enabled the `gix/max-performance-safe` feature for the build, which would have required us to build `zlib-ng` and thus required cmake, etc.

I don't actually use the upstream expression (I use the upstream repo, obviously) so I don't really tend to backport changes like that. Maybe I'm not really the best reviewer/owner for this package, in that sense. But this patch LGTM in any case.
