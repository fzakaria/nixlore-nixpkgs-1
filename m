From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-io-cli: init at 4.0.2
Date: Fri, 19 Jul 2024 21:32:26 +0000
Message-ID: <327613.c2240191594@nixpkgs.nixlore.dev>
In-Reply-To: <327613@nixpkgs.nixlore.dev>
References: <327613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327613#issuecomment-2240191594
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 327613` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- crates-io-cli

ℹ️ Build failed due to:
```
* warning: libgit2-sys@0.14.2+1.5.1: libgit2/src/libgit2/streams/stransport.c:13:10: fatal error: 'Security/SecureTransport.h' file not found
  warning: libgit2-sys@0.14.2+1.5.1: #include <Security/SecureTransport.h>
```
