From: "GKHWB" <GKHWB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-tui:1.1.3->1.2.1
Date: Fri, 27 Jun 2025 15:24:19 +0000
Message-ID: <419402.c3013450093@nixpkgs.nixlore.dev>
In-Reply-To: <419402@nixpkgs.nixlore.dev>
References: <419402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419402#issuecomment-3013450093
X-GitHub-Login: GKHWB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it tries to put a lock file in $HOME? Run it under strace to see what it does (or tries to do).

I ran it through strace, and it does in fact try to put a lockfile at $HOME/.cache/jellyfin-tui.lock. I made a custom fork and turned that functionality off and lo and behold, building the package from that fork works without issue. Do you happen to know what the best practice for accommodating that lockfile in the package would be?
