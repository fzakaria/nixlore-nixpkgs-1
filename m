From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix darwin build
Date: Thu, 26 Dec 2024 00:38:14 +0000
Message-ID: <366504.c2562041245@nixpkgs.nixlore.dev>
In-Reply-To: <366504@nixpkgs.nixlore.dev>
References: <366504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366504#issuecomment-2562041245
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is more of libunwind from nongnu being the only libunwind implementation to have `unw_strerror`. We might see if LLVM could implement the method, it doesn't have any issues or PR's related to it. Might be worth seeing if they could implement it or accept a PR adding it.

it's easy enough to implement but it's out of scope for this PR
