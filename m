From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Sun, 05 Nov 2023 09:23:28 +0000
Message-ID: <265490.c1793671299@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1793671299
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But yeah, on both FreeBSD and wasm, there are no files to link to.  I wonder if they're Linux-specific — it wouldn't surprise me.
