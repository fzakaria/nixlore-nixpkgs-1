From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: 0.9.8-r16 -> 0.9.8-r16-unstable-2023-07-21
Date: Thu, 09 Jan 2025 23:20:42 +0000
Message-ID: <371676.c2581433052@nixpkgs.nixlore.dev>
In-Reply-To: <371676@nixpkgs.nixlore.dev>
References: <371676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371676#issuecomment-2581433052
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also considering dropping this package entirely in favor of vanilla, now that upstream has picked up steam again (and downstream/jesec development is stalled).

@kannibalox If I'm remembering correct, you're a pretty heavy user of rTorrent (correct me if I'm wrong)? Were you ever using jesec's fork (as your PRs to his indicate), and if so, did you switch to vanilla when 0.15.0 was cut?

cc @pshirshov for additional thoughts as you've indicated you're a user of jesec's fork as you opened the issue. Is there a killer feature that keeps you on jesec's fork now that upstream has 0.15.0 now? (JSON-RPC and misc. performance improvements I guess?)
