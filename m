From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: Consolidate the wantedBy of user and system units behind a autoStart boolean option
Date: Mon, 04 Nov 2024 13:00:19 +0000
Message-ID: <353371.c2454656162@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371#issuecomment-2454656162
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. One would have to use `mkForce false` but that would only change that one entry. If someone adds more than one item to wanredBy it will still be there if autoStart is false.

I found a few targets missreplaced and fixed them tho.
