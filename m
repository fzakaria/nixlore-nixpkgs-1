From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: capture the switch output to the journal
Date: Sun, 11 Feb 2024 10:22:53 +0000
Message-ID: <287968.c1937526187@nixpkgs.nixlore.dev>
In-Reply-To: <287968@nixpkgs.nixlore.dev>
References: <287968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287968#issuecomment-1937526187
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea in general, but I feel like there should be an opt-out. Maybe an option given to nixos-rebuild?
Also, does this mean that I cannot use my nixos-rebuild to switch to a system that was built prior to this change? It doesn't look like there are checks in place for whether that script exists. `nixos-rebuild --rollback switch` would just fail.
