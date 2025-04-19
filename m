From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: 2.0.0-unstable-2024-12-25 -> 2.0.0-unstable-2025-04-01
Date: Sat, 19 Apr 2025 14:18:33 +0000
Message-ID: <383102.c2816725596@nixpkgs.nixlore.dev>
In-Reply-To: <383102@nixpkgs.nixlore.dev>
References: <383102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383102#issuecomment-2816725596
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm....
> 
> ```
> Thread 21 "Mesen" received signal SIGSEGV, Segmentation fault.
> [Switching to Thread 0x7fbed24cc6c0 (LWP 50269)]
> 0x00007fbed12d8260 in wl_proxy_get_version () from /nix/store/57k6cvcg2sl7dazypggn9vv5ip9xdac2-wayland-1.23.1/lib/libwayland-client.so.0
> ```
> 
> Interesting, it isn't mesen itself that just crashes. Now this is weird! If it does work for you, feel free to ignore this issue, this might be something in the rest of my setup.

I just wiped out my config state and rebuilt and it's working alright.
