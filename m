From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: cross compile
Date: Fri, 04 Apr 2025 10:52:30 +0000
Message-ID: <395996.r2742588111@nixpkgs.nixlore.dev>
In-Reply-To: <395996@nixpkgs.nixlore.dev>
References: <395996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395996#pullrequestreview-2742588111
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested by building on x86_64-linux:
- [x] pkgs.jemalloc
- [x] pkgsCross.aarch64-multiplatform.jemalloc
- [x] pkgsCross.riscv64.jemalloc

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
