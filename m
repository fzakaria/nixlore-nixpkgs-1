From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add aarch64-windows
Date: Mon, 30 Oct 2023 06:55:28 +0000
Message-ID: <263714.c1784584357@nixpkgs.nixlore.dev>
In-Reply-To: <263714@nixpkgs.nixlore.dev>
References: <263714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263714#issuecomment-1784584357
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for building UEFI binaries, right?  Just checking.

> Building compiler-rt for aarch64-windows is possible and yield a working LLVM cross-compiler to aarch64-windows.

Won't LLVM accept `aarch64-unknown-uefi`?
