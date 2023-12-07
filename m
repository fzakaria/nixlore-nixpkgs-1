From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 25.1 -> 26.0
Date: Thu, 07 Dec 2023 22:23:35 +0000
Message-ID: <272548.c1846201595@nixpkgs.nixlore.dev>
In-Reply-To: <272548@nixpkgs.nixlore.dev>
References: <272548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272548#issuecomment-1846201595
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am going to try whether the unmerged patch from [bitcoin/bitcoin#26915](https://github.com/bitcoin/bitcoin/pull/26915) fixes our issue.

No, it doesn't. The issue is in `wallet/test/wallet_tests.cpp.test` not in Python functional tests.
