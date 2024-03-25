From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FreeBSD: Rework scope + building libc
Date: Mon, 25 Mar 2024 12:12:56 +0000
Message-ID: <298849.c2017867495@nixpkgs.nixlore.dev>
In-Reply-To: <298849@nixpkgs.nixlore.dev>
References: <298849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298849#issuecomment-2017867495
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build just failed for me with 

```
/build/xinstall-bootstrap-filtered-src/lib/libnetbsd/sha2.h:38:10: fatal error: sha384.h: No such file or directory
```

-----------

I definitely like the `by-name` thing! I wonder if it makes sense to do that separately, without any semantic changes.
