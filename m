From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 15:36:44 +0000
Message-ID: <351902.c2453469558@nixpkgs.nixlore.dev>
In-Reply-To: <351902@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#issuecomment-2453469558
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, this error is due the update of `materialX` in 993ec329851b363c24ceac95034c6bc7111acb0b by @mweinelt 
As I've said in https://github.com/NixOS/nixpkgs/pull/326466#issuecomment-2293033805 `materialX` should not have been updated.
It may have been a good idea to go through a PR workflow  and have me tagged in it. I then would have been able to catch that.

The only reasonable way forward in light of ZHF #352882 is to revert the update from the above commit.

I tested this PR with it and it builds fine, then.
