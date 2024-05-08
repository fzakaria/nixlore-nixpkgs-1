From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix linking with `lld` 17+
Date: Wed, 08 May 2024 07:31:55 +0000
Message-ID: <309884.r2044855145@nixpkgs.nixlore.dev>
In-Reply-To: <309884@nixpkgs.nixlore.dev>
References: <309884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309884#pullrequestreview-2044855145
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. was not aware that `+=` works on make command line, nice!

tested `pkgsCross.mingwW64.libxcrypt`, `pkgsLLVM.libxcrypt` on x64 linux and that adding a no-op `LDFLAGS+=-Wl,-g` to `pkgsLLVM` works.

Reviewed-by: ghost <ghost@users.noreply.github.com>
