From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupatch: fix segfault on cleanup
Date: Tue, 27 Aug 2024 14:32:46 +0000
Message-ID: <337473.c2312741585@nixpkgs.nixlore.dev>
In-Reply-To: <337473@nixpkgs.nixlore.dev>
References: <337473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337473#issuecomment-2312741585
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@tie did you intend to do the bump on master or shall I handle it?

I’ll open a PR with the updated package, but I may need some help with stdenv changes since we have to run `./bootstrap` for gnulib (that release tarballs vendor).
