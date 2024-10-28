From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 28 Oct 2024 18:56:55 +0000
Message-ID: <326623.c2442384521@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2442384521
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrew-isakov, hi there!

Apologies for some stale on the PR.

The (semi-) blocker I currently see is the issue with non-systemd-resolved setup previously reported by @bobvanderlinden, but maybe its worth re-checking (since OpenVPN 3 should work with such setup too).

I would be thankful if anyone could test/troubleshoot such a setup (since mine is systemd-resolved one).
