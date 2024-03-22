From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 23.07 -> 23.11
Date: Fri, 22 Mar 2024 08:09:09 +0000
Message-ID: <297787.c2014550952@nixpkgs.nixlore.dev>
In-Reply-To: <297787@nixpkgs.nixlore.dev>
References: <297787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297787#issuecomment-2014550952
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we mark it broken for LQX so we don't spend time building it for nothing?

There is currently no way to figure out if the current kernel is an LQX kernel. So we would need a new flag there. Since this PR only touches DPDK and doesn't introduce new regressions in this area, I would consider this out of scope for this change.
