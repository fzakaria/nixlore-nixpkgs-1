From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: package failing with GCC 14
Date: Mon, 24 Mar 2025 09:45:11 +0000
Message-ID: <388196.c2747497320@nixpkgs.nixlore.dev>
In-Reply-To: <388196@nixpkgs.nixlore.dev>
References: <388196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388196#issuecomment-2747497320
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. I've tried to contribute with the effort, and while I managed to fix some packages by simply updating it, or by submitting a patch upstream, with some it may not be possible/hard to do. 

I do think that for some **outdated** packages we should pin the compiler version, or at least explicitly remove some warnings.

This is just two example, but I'm sure by looking more deeply, a lot of the list fall under this:
- `dlx` (hard to fix, no repository)
- `alan_2` : definitely won't be updated, as it is an old version (we have `alan_2` for v2.x.x, and `alan` for v3.x.x)
