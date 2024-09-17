From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Tue, 17 Sep 2024 07:13:55 +0000
Message-ID: <342072.c2354728015@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2354728015
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry I can't give final review as I'm not really familiar with `lib` function guidelines.

No problem, and thanks for letting me know to look for another reviewer.

> The only thing arise to my mind now is testing if `hash = ""` (assuming `lib.fakeHash`) and `sha256 = ""` (also assuming `lib.fakeHash` and would error out with SRI hash) still works as expected

:+1: 
I serendipitously realised this was a concern while (re)reading the doc's chapter on fetchers, and was just writing a fix for it  :D

> And I'm preparing for GRE test at Friday

加油！
