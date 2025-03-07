From: "abelcheung" <abelcheung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] python312Packages.types-lxml: fix tests
Date: Fri, 07 Mar 2025 17:17:46 +0000
Message-ID: <378668.c2706993896@nixpkgs.nixlore.dev>
In-Reply-To: <378668@nixpkgs.nixlore.dev>
References: <378668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378668#issuecomment-2706993896
X-GitHub-Login: abelcheung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst This is the maintainer of `types-lxml`. I think I have found the cause of test failure after moving test files around. After next release (not scheduled yet), you can try to check out if disabling the 2 tests is still needed. Thanks!
