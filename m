From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: re-enable tests for many packages
Date: Mon, 24 Feb 2025 18:26:31 +0000
Message-ID: <384127.c2679311271@nixpkgs.nixlore.dev>
In-Reply-To: <384127@nixpkgs.nixlore.dev>
References: <384127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384127#issuecomment-2679311271
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fear that some of them are flaky. But I still think we should bite this bullet.

My thoughts exactly. I kept a ton that "built on my machine" because their comments said they were flaky, but for the ones that offer no reason, I'd err on the side of taking them off and possibly adding back when they bite us _with an explanation_ rather than keep them until some eventual manual fine-grained sweep.

Maybe we ought to even *require* a reason added (e.g. issue/pull link) for new overrides so they don't stick around forever. Not too long ago, `configuration-common` was just over 3k LOC, it's 10% less at this point
