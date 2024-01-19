From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Fri, 19 Jan 2024 12:10:26 +0000
Message-ID: <281858.c1900303800@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1900303800
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2, so should we track down whoever maintains these python libraries and ask them to add older pins?

I am currently trying if this works: Adding pins for `cryptography_40` and thus required `pyopenssl` 23.1.1.

Will report in a few minutes.

> Also, no-one was tagged for review -- who is aware of this PR even?

Ideally the people from #281027, I posted there.
