From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Mon, 20 Nov 2023 11:13:23 +0000
Message-ID: <268600.r1739549886@nixpkgs.nixlore.dev>
In-Reply-To: <268600@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#pullrequestreview-1739549886
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on aarch64-darwin using `nixpkgs-review pr 268600`

```
error: builder for '/nix/store/8zaqdrfyvap4k6hcbvi5gw4qjz3w3z1f-moarvm-2023.09.drv' failed with exit code 1;
       last 10 log lines:
       >     probing if your acos() returns NaN for negative values  YES
       >     probing if you have isnan .......................... YES
       >     probing if you have isinf .......................... YES
       >     probing if you have signbit ........................ YES
       >     your CPU can't read unaligned values for any of int32 int64 num64
       >     probing the size of pointers ....................... 8
       > FAIL
       >     Missing /usr/bin/arch
       >
       > Configuration PANIC. A Makefile could not be generated.
```
