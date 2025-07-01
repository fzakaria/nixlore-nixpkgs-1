From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Tue, 01 Jul 2025 15:43:34 +0000
Message-ID: <394444.c3024575178@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3024575178
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How to discover these breakages and count them? Pushing upstream or nix maintainers to fix it looks like a better long-term strategy.

I guess it's about evaluating one of [these jobsets](https://hydra.nixos.org/project/nixpkgs) locally (with cmake changes applied) and comparing the number of failures to see how many more appeared. It's very resource-intensive... It might be possible to get some help with evaluation. I remember vcunat creating separate smaller jobsets for some PRs. It's worth asking around in nixos matrix.

> Does it work reliably? The MR references some issues, like [this one](https://gitlab.kitware.com/cmake/cmake/-/issues/26609).

I have tried compiling a test project (something like [this](https://www.reddit.com/r/cpp/comments/1j7vplc/gcc_support_std_module_with_cmake_40_now/)) on Arch, and it worked. Perhaps it was some packaging issue.
