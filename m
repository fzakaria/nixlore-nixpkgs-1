From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chain: init at 0-unstable-2024-08-09
Date: Fri, 11 Oct 2024 16:25:12 +0000
Message-ID: <342850.c2407747025@nixpkgs.nixlore.dev>
In-Reply-To: <342850@nixpkgs.nixlore.dev>
References: <342850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342850#issuecomment-2407747025
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `aarch64-darwin`

  :x: 1 package failed to build:

- git-chain
```
       >   cargo:warning=libgit2/src/libgit2/streams/stransport.c:13:10: fatal error: 'Security/SecureTransport.h' file not found
       >   cargo:warning=#include <Security/SecureTransport.h>
       >   cargo:warning=         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >   cargo:warning=1 error generated.
```
