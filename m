From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Mon, 01 Jul 2024 19:19:31 +0000
Message-ID: <262124.c2200859611@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2200859611
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We didn’t have `nodejs.passthru.tests` before, added `testVersion` in the latest commit 😅

```
error: building of '/nix/store/dhxc43mgbqc2dbqmhx16dw5crgmxl4w4-llvm-16.0.6.drv^dev' from .drv file timed out after 3600 seconds
```
Uh, yes, LLVM build exceeds timeouts on ofborg 😅
