From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 3.0 -> 7.0
Date: Fri, 29 Nov 2024 07:48:27 +0000
Message-ID: <355401.c2507256769@nixpkgs.nixlore.dev>
In-Reply-To: <355401@nixpkgs.nixlore.dev>
References: <355401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355401#issuecomment-2507256769
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please fix build for Darwin or mark as broken.
```
Error while scanning dependencies for /tmp/nix-build-sv-lang-7.0.drv-0/source/build/source/AllSyntax.cpp:
In file included from /tmp/nix-build-sv-lang-7.0.drv-0/source/build/source/AllSyntax.cpp:8:
In file included from /tmp/nix-build-sv-lang-7.0.drv-0/source/build/source/slang/syntax/AllSyntax.h:10:
In file included from /tmp/nix-build-sv-lang-7.0.drv-0/source/source/../include/slang/parsing/Token.h:10:
/tmp/nix-build-sv-lang-7.0.drv-0/source/source/../include/slang/numeric/SVInt.h:10:10: fatal error: 'bit' file not found
```
Edit: oh, it's the same error.
