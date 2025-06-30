From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 21:04:53 +0000
Message-ID: <419604.c3020722945@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020722945
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue is my bad. I just tested `opencode` with `opencode --help` which works (because it doesn't use the `tui` binary). Adding `go` to the dependencies would be a solution. However, I'm not sure if this would be the right solution, since then the tui is executed with `go run`. What do you think, should we use this implementation until we find another solution?
