From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc
Date: Thu, 16 Jan 2025 20:08:25 +0000
Message-ID: <369527.c2596798037@nixpkgs.nixlore.dev>
In-Reply-To: <369527@nixpkgs.nixlore.dev>
References: <369527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369527#issuecomment-2596798037
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hm, some functions probs just need some int declarations: https://gcc.gnu.org/gcc-14/porting_to.html#c

Reading this, I think, as clang needed, gcc now also needs those flags to be added so that the checks of tinycc don't fail.
