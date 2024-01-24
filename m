From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop LLVM8
Date: Wed, 24 Jan 2024 19:01:14 +0000
Message-ID: <283551.c1908744071@nixpkgs.nixlore.dev>
In-Reply-To: <283551@nixpkgs.nixlore.dev>
References: <283551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283551#issuecomment-1908744071
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 283551` rather than `nixpkgs-review rev HEAD` rebuilds `tests.cc-wrapper.supported` on x64 linux.

Result of `nixpkgs-review pr 283551` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tests.cc-wrapper.supported
