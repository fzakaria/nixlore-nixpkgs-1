From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.10.0 -> 0.10.2
Date: Fri, 21 Feb 2025 15:07:58 +0000
Message-ID: <379553.c2674801417@nixpkgs.nixlore.dev>
In-Reply-To: <379553@nixpkgs.nixlore.dev>
References: <379553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379553#issuecomment-2674801417
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the `beautiful_mnist.py` example, but it failed with `AttributeError: module 'tinygrad.runtime.autogen.libc' has no attribute 'syscall'`, I think it's having trouble loading libc: https://github.com/tinygrad/tinygrad/blob/2318d7ac51d39f343eae447a9716d4a79ff602e9/tinygrad/runtime/autogen/libc.py#L30, and there are many many more instances of find_library that might need to be fixed/patches.
