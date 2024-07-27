From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ananicy-cpp: make bpfSupport optional
Date: Sat, 27 Jul 2024 19:43:48 +0000
Message-ID: <330488.c2254237263@nixpkgs.nixlore.dev>
In-Reply-To: <330488@nixpkgs.nixlore.dev>
References: <330488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330488#issuecomment-2254237263
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can use stdenv instead of clangStdenv with `bpfSupport` set to false.

According to the docs, we could use `GCC` if `bpf` is disabled. But let's not complicate it further, my motto is "if its not broken don't fix it". `Clang` is better supported by `ananicy-cpp` anyway.
