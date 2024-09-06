From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: 2.11 -> 2.14
Date: Fri, 06 Sep 2024 02:37:33 +0000
Message-ID: <339954.c2333073845@nixpkgs.nixlore.dev>
In-Reply-To: <339954@nixpkgs.nixlore.dev>
References: <339954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339954#issuecomment-2333073845
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some basic testing of this by browsing some source files, archive files, and manpages after setting this package as my pager manually. Everything seems to work, I get colors when I didn't before based on my comment at https://github.com/NixOS/nixpkgs/issues/319128#issuecomment-2212539641.

Note that this doesn't address the comments coming up there or the work that @shaver is looking into, as I had to disable the system-wide config, add the `nvimpager` package to my package set in home-manager, and set `LESSOPEN` manually.
