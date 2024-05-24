From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Fri, 24 May 2024 16:02:38 +0000
Message-ID: <313490.c2129892041@nixpkgs.nixlore.dev>
In-Reply-To: <313490@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#issuecomment-2129892041
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this error on ofborg's Darwin build attempt:

```
tmp/nix-build-sequoia-wot-0.11.0.drv-0/source/target/x86_64-apple-darwin/release/deps/sq_wot_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: ld: framework not found SystemConfiguration
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```

So I pushed an attempt to fix it.
