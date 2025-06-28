From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: cleanup and enable other Unix platforms
Date: Sat, 28 Jun 2025 22:05:41 +0000
Message-ID: <420855.c3016086463@nixpkgs.nixlore.dev>
In-Reply-To: <420855@nixpkgs.nixlore.dev>
References: <420855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420855#issuecomment-3016086463
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 420855`

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/15948561968

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- star

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- star

---

Error logs: `x86_64-darwin`

star
<pre>./IncludeDefine.h:24:10: fatal error: 'omp.h' file not found
   24 | #include <omp.h>
      |          ^~~~~~~
1 error generated.
In file included from streamFuns.cpp:1:
In file included from ./streamFuns.h:4:
In file included from ./Parameters.h:4:
./IncludeDefine.h:24:10: fatal error: 'omp.h' file not found
   24 | #include <omp.h>
      |          ^~~~~~~
1 error generated.
In file included from twoPassRunPass1.cpp:1:
In file included from ./twoPassRunPass1.h:4:
In file included from ./Parameters.h:4:
./IncludeDefine.h:24:10: fatal error: 'omp.h' file not found
   24 | #include <omp.h>
      |          ^~~~~~~
1 error generated.
Makefile:138: Depend.list: No such file or directory
make: *** [Makefile:137: Depend.list] Error 1</pre>
