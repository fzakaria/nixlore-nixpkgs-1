From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] guix: 1.4.0 -> 1.4.0-unstable-2025-06.24
Date: Fri, 27 Jun 2025 03:45:44 +0000
Message-ID: <419848.r2964632216@nixpkgs.nixlore.dev>
In-Reply-To: <419848@nixpkgs.nixlore.dev>
References: <419848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419848#pullrequestreview-2964632216
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
$ guix repl -- abstract-socket-vuln-check.scm
substitute: looking for substitutes on 'https://ci.guix.gnu.org'... 100.0%
substitute: looking for substitutes on 'https://bordeaux.guix.gnu.org'... 100.0%
building path(s) `/gnu/store/h4b49mmbrbpgji6x234aqq07kq5zlal5-check-abstract-socket-hole'
Backtrace:
           2 (primitive-load "/gnu/store/wlp1r3a4vn52k4f2w8nc7isl27s?")
In ice-9/eval.scm:
    619:8  1 (_ #(#<directory (guile-user) 7ffff7810c80> #<input-o?>))
In unknown file:
           0 (connect #<input-output: socket 6> 1 "\x00-685e136f-523?")

ERROR: In procedure connect:
In procedure connect: Connection refused
builder for `/gnu/store/m92k3sgih534nwc792hyrdih172nvh08-check-abstract-socket-hole.drv' failed with exit code 1
killing process 523219
Abstract Unix-domain socket hole is CLOSED, build failed with "build of `/gnu/store/m92k3sgih534nwc792hyrdih172nvh08-check-abstract-socket-hole.drv' failed".
```

Reviewed-by: hpfr <hpfr@users.noreply.github.com>
