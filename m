From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Tue, 01 Jul 2025 13:00:10 +0000
Message-ID: <394444.c3023921278@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3023921278
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there are far too many breakages because of that

How to discover these breakages and count them? Pushing upstream or nix maintainers to fix it looks like a better long-term strategy.

> it finally has [support for import std; with GCC](https://gitlab.kitware.com/cmake/cmake/-/merge_requests/10023).

Does it work reliably? The MR references some issues, like [this one](https://gitlab.kitware.com/cmake/cmake/-/issues/26609).
