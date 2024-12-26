From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: fix darwin build
Date: Thu, 26 Dec 2024 00:30:21 +0000
Message-ID: <366504.c2562038847@nixpkgs.nixlore.dev>
In-Reply-To: <366504@nixpkgs.nixlore.dev>
References: <366504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366504#issuecomment-2562038847
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of libunwind from nongnu being the only libunwind implementation to have `unw_strerror`. We might see if LLVM could implement the method, it doesn't have any issues or PR's related to it. Might be worth seeing if they could implement it or accept a PR adding it.
