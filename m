From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: 1.3.0 -> 1.3.1
Date: Fri, 12 Jan 2024 23:42:35 +0000
Message-ID: <280502.c1890148981@nixpkgs.nixlore.dev>
In-Reply-To: <280502@nixpkgs.nixlore.dev>
References: <280502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280502#issuecomment-1890148981
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me on macos 12 x86_64:

```
/tmp/nix-build-wamr-1.3.1.drv-0/source/core/shared/platform/common/posix/posix_memmap.c:82:22: error: use of undeclared identifier 'MAP_32BIT'
```

Fails on ofborg too
