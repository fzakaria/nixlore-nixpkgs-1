From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensaml-cpp: fix darwin builds
Date: Sun, 12 May 2024 05:59:31 +0000
Message-ID: <310979.r2051295721@nixpkgs.nixlore.dev>
In-Reply-To: <310979@nixpkgs.nixlore.dev>
References: <310979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310979#pullrequestreview-2051295721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 310979` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- shibboleth-sp

  1 package built:

- opensaml-cpp

`shibboleth-sp` failure is unrelated (missing CoreServices)
```
ld: framework not found CoreServices
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:1388: libshibsp-lite.la] Error 1
make[3]: *** Waiting for unfinished jobs....
```

Reviewed-by: ghost <ghost@users.noreply.github.com>
