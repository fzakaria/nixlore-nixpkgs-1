From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Factorio: Add Hugepages support
Date: Mon, 06 Nov 2023 22:22:28 +0000
Message-ID: <265887.c1796870220@nixpkgs.nixlore.dev>
In-Reply-To: <265887@nixpkgs.nixlore.dev>
References: <265887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265887#issuecomment-1796870220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From dpdk, I know one has to reserve 1GB pages at boot time via kernel command line. Otherwise memory becomes to fragmented to do it.
