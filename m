From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Thu, 01 May 2025 19:29:54 +0000
Message-ID: <400417.c2845580529@nixpkgs.nixlore.dev>
In-Reply-To: <400417@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#issuecomment-2845580529
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be worth it adding a comment pointing out on why we are fetching a tarball instead of building it natively, specially for someone else who might want to help out future maintainers of this package if need be.
Maybe adding a comment in there like  `not to try re-building using the native rust helpers atm since it is pending on those issues you listed above and once those issues get resolved maybe re-doing the packaging using the native rust helpers instead.`

if you see that it fits if not otherwise it looks good to me
