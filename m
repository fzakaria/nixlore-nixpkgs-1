From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop LLVM10
Date: Fri, 26 Jan 2024 04:23:41 +0000
Message-ID: <283913.c1911459695@nixpkgs.nixlore.dev>
In-Reply-To: <283913@nixpkgs.nixlore.dev>
References: <283913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283913#issuecomment-1911459695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 283913` rather than `nixpkgs-review rev HEAD` rebuilds `tests.cc-wrapper.supported` on x64 linux.

Result of `nixpkgs-review pr 283913` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tests.cc-wrapper.supported
