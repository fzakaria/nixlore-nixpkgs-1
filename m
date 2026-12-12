From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix musl build by disabling use of sbrk()
Date: Sat, 12 Dec 2026 17:44:39 +0000
Message-ID: <590228.c7656757143@nixpkgs.nixlore.dev>
In-Reply-To: <590228@nixpkgs.nixlore.dev>
References: <590228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590228#issuecomment-7656757143
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce by building pkgsMusl.jemalloc on aarch64-linux, so not limited to isStatic.
