From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Tue, 17 Sep 2024 06:48:47 +0000
Message-ID: <342072.c2354687822@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2354687822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Aleksanaa if this passes your review, I'll do one last no-diff rebase (as a treat) and this should be good to merge.

I'm sorry I can't give final review as I'm not really familiar with `lib` function guidelines. The only thing arise to my mind now is testing if `hash = ""` (assuming `lib.fakeHash`) and `sha256 = ""` (also assuming `lib.fakeHash` and would error out with SRI hash) still works as expected

(And I'm preparing for GRE test at Friday)
