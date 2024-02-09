From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 16.0.6 -> 17.0.6 on Linux
Date: Fri, 09 Feb 2024 21:16:32 +0000
Message-ID: <285333.c1936614552@nixpkgs.nixlore.dev>
In-Reply-To: <285333@nixpkgs.nixlore.dev>
References: <285333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285333#issuecomment-1936614552
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failures are because need to stop passing `-march` in the cc wrapper with `-target bpf`.  That's probably worth doing before we go ahead with this.
