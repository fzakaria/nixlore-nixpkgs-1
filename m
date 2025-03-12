From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromaprint: add checks
Date: Wed, 12 Mar 2025 17:03:14 +0000
Message-ID: <389190.c2718548385@nixpkgs.nixlore.dev>
In-Reply-To: <389190@nixpkgs.nixlore.dev>
References: <389190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389190#issuecomment-2718548385
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg for x86_64-darwin tried to build llvm from source and timed out
```
error: building of '/nix/store/[snip]-llvm-19.1.7.drv^lib,out' from .drv file timed out after 3600 seconds
```
