From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.1.0 -> 1.2.1
Date: Sun, 29 Jun 2025 09:27:21 +0000
Message-ID: <420930.c3016470647@nixpkgs.nixlore.dev>
In-Reply-To: <420930@nixpkgs.nixlore.dev>
References: <420930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420930#issuecomment-3016470647
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `env.NIX_CFLAGS_COMPILE = "-fpermissive";` and `hardeningDisable = lib.optional stdenv.cc.isClang "format";` is not needed any more. Build is OK without it on darwin and linux.
