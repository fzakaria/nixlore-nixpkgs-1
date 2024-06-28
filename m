From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: provide a $libgcc/$target/lib -> $libgcc/lib symlink
Date: Fri, 28 Jun 2024 19:44:29 +0000
Message-ID: <316334.c2197528230@nixpkgs.nixlore.dev>
In-Reply-To: <316334@nixpkgs.nixlore.dev>
References: <316334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316334#issuecomment-2197528230
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only affects packages where `host.config != target.config` and `$host-strip` can't be a substitute for a `$target-strip`. Thus all native platforms do not see any rebuilds at all and "only" `pkgsCross.*` (almost all of them) do.
