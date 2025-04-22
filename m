From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.24 -> 1.25
Date: Tue, 22 Apr 2025 22:54:32 +0000
Message-ID: <392644.c2822644731@nixpkgs.nixlore.dev>
In-Reply-To: <392644@nixpkgs.nixlore.dev>
References: <392644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392644#issuecomment-2822644731
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on Darwin:

```
  CC       recover.lo
lock.c:294:11: error: call to undeclared function 'clock_nanosleep'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  294 |       if (clock_nanosleep (CLOCK_REALTIME, 0, iv, &r))
      |           ^
1 error generated.
```
