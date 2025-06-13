From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: revamp and test compatible Kernel versions
Date: Fri, 13 Jun 2025 18:19:45 +0000
Message-ID: <352399.c2971191632@nixpkgs.nixlore.dev>
In-Reply-To: <352399@nixpkgs.nixlore.dev>
References: <352399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352399#issuecomment-2971191632
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated for upstream changes with the flag. Since upstream now explicitly prevents building by default with unsupported Kernel versions and we also don’t support doing so, this is opt-in only and not even zfs_unstable will have it (after all, the flag has been needed to build against unsupported Kernels for several months and we haven’t had it and no one has complained afaik).

fwiw i've many times had to force nixos to build zfs on unsupported kernel to support new hardware or apply patches and i imagine i will do again. +1 for making this easier- maybe even worth adding documentation how to do this
