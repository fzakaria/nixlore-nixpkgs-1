From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tarball job optimizations
Date: Mon, 22 Apr 2024 20:59:10 +0000
Message-ID: <306095.c2070942636@nixpkgs.nixlore.dev>
In-Reply-To: <306095@nixpkgs.nixlore.dev>
References: <306095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306095#issuecomment-2070942636
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some completely unscientific testing (`sudo time -v -- nix-build [snip].drv`, so no eval, 7950X3D).

Before: OOM 10 minutes in.

After:
```
Elapsed (wall clock) time (h:mm:ss or m:ss): 0:48.04
Maximum resident set size (kbytes): 7345228
```
