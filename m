From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plausible, nixos/plausible: Add `listenAddress` option
Date: Sat, 11 Nov 2023 12:07:16 +0000
Message-ID: <266702.c1806799402@nixpkgs.nixlore.dev>
In-Reply-To: <266702@nixpkgs.nixlore.dev>
References: <266702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266702#issuecomment-1806799402
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I tested:

* The NixOS tests
* Checked the the landing page looks correctly in a throwaway VM via `QEMU_NET_OPTS` (also improved the manual for it, see #266709)
* Deployed it to my production Plausible (1.4, not 2.0) backported to NixOS 23.05
