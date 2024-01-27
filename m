From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bcachefs-tools fails to cross-compile
Date: Sat, 27 Jan 2024 01:59:50 +0000
Message-ID: <283926.c1912911708@nixpkgs.nixlore.dev>
In-Reply-To: <283926@nixpkgs.nixlore.dev>
References: <283926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283926#issuecomment-1912911708
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's using a non-prefixed version of `ar`, it should instead be using `$AR`
