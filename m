From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Wed, 22 Jan 2025 19:41:25 +0000
Message-ID: <368672.c2608115873@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2608115873
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, because of this, packages like `blender-hip` and ollama with rocm acceleration are also failing to build.

For kernel 6.12 this issue was fixed for me, with kernel 6.13 I get the llvm errors again. 😅
