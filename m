From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 5.15.0 -> 5.16.0
Date: Wed, 01 May 2024 22:12:49 +0000
Message-ID: <308308.c2089221283@nixpkgs.nixlore.dev>
In-Reply-To: <308308@nixpkgs.nixlore.dev>
References: <308308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308308#issuecomment-2089221283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm wierd errors at ofborg's attempt to build the darwin package:

```
waiting for the big garbage collector lock...
   Compiling test-utils v0.0.0 (/private/tmp/nix-build-texlab-5.16.0.drv-0/source/crates/test-utils)
error: failed to write query cache to `/private/tmp/nix-build-texlab-5.16.0.drv-0/source/target/x86_64-apple-darwin/release/incremental/test_utils-3i0jvz7cxtso9/s-gvrwertfs3-72v81s-working/query-cache.bin`: No space left on device (os error 28)
error: could not compile `test-utils` (lib) due to 1 previous error
finding garbage collector roots...
deleting garbage...
```

I suspect these errors won't arise on Hydra, what do you think @kira-bruneau ?
