From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netpbm: 11.5.2 -> 11.5.3
Date: Wed, 13 Mar 2024 21:32:29 +0000
Message-ID: <295588.r1935255185@nixpkgs.nixlore.dev>
In-Reply-To: <295588@nixpkgs.nixlore.dev>
References: <295588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295588#pullrequestreview-1935255185
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> 4 packages failed to build:
> * [...snip packages that are broken on the base branch...]
> * tests.testers.nixosTest-example

This test might not be deterministic -- the second time I ran it it worked.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
