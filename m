From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: difftastic
Date: Wed, 29 May 2024 23:54:40 +0000
Message-ID: <315634.c2138432096@nixpkgs.nixlore.dev>
In-Reply-To: <315634@nixpkgs.nixlore.dev>
References: <315634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315634#issuecomment-2138432096
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracting the actual error:

```
warning: libmimalloc-sys@0.1.24: In file included from c_src/mimalloc/src/static.c:24:
warning: libmimalloc-sys@0.1.24: In file included from c_src/mimalloc/src/random.c:198:
warning: libmimalloc-sys@0.1.24: /nix/store/xillssqgyfw8bzda8mqq2wd4k1nbqxmd-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
warning: libmimalloc-sys@0.1.24: typedef CCCryptorStatus CCRNGStatus;
```
