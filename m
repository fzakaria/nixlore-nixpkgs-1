From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Fri, 25 Sep 2026 16:57:10 +0000
Message-ID: <330457.c5836204729@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-5836204729
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm picking this up again as something to poke at during the hack days at NixCon.  There are currently merge conflicts caused by #455994 that need resolving; I've made a start there but it's not a trivial merge. Otherwise, from my perspective I think the only thing that's missing right now is documenting the new options in [`fetchers.chapter.md`](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md).
