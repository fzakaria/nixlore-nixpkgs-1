From: "kannibalox" <kannibalox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: 0.9.8-r16 -> 0.9.8-r16-unstable-2023-07-21
Date: Mon, 13 Jan 2025 13:54:05 +0000
Message-ID: <371676.c2587167472@nixpkgs.nixlore.dev>
In-Reply-To: <371676@nixpkgs.nixlore.dev>
References: <371676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371676#issuecomment-2587167472
X-GitHub-Login: kannibalox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kannibalox If I'm remembering correct, you're a pretty heavy user of rTorrent (correct me if I'm wrong)? Were you ever using jesec's fork (as your PRs to his indicate), and if so, did you switch to vanilla when 0.15.0 was cut?

I'm currently still using my own modified version of jesec's fork, but one of my goals is to get vanilla to point where I don't have to do that anymore (e.g. I just opened a PR for JSON-RPC support). Some of the things compilation things jesec does (linking to mimalloc, compiling with C++17) can still be done on vanilla, if that sounds of interest to you.
