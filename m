From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: arm64 and Darwin ZHF fixes
Date: Mon, 05 May 2025 10:23:45 +0000
Message-ID: <404240.r2814386139@nixpkgs.nixlore.dev>
In-Reply-To: <404240@nixpkgs.nixlore.dev>
References: <404240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404240#pullrequestreview-2814386139
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a test failure due to a test timing out:
```
[ RUN      ] regression-4582
[       OK ] regression-4582 (47608 ms)
[ RUN      ] regression-1118
[  FAILED  ] regression-1118 (120000 ms): timed out after 120 seconds
[ RUN      ] regression-4340
[       OK ] regression-4340 (53928 ms)
[ RUN      ] regression-4284
[       OK ] regression-4284 (54865 ms)
[==========] 
[  PASSED  ] 140 test(s).
[  FAILED  ] 1 test(s), listed below:
[  FAILED  ] regression-1118
make: *** [Makefile:240: test-full-programs-debug] Error 1
```
Probably not reproducable, not sure if we should do something about that.

Full log: https://gist.github.com/LordMZTE/682687d6da2b388a0134fe6e3eaaa016
