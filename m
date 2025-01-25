From: "krzysiek4321" <krzysiek4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Sat, 25 Jan 2025 00:34:07 +0000
Message-ID: <369739.c2613661183@nixpkgs.nixlore.dev>
In-Reply-To: <369739@nixpkgs.nixlore.dev>
References: <369739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739#issuecomment-2613661183
X-GitHub-Login: krzysiek4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master to get it back to mergable state. The E2BIG problem occurred also on 6.13 so I changed version check to be 6.12+ for now.
