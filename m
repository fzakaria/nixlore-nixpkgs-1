From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebuild-mode: 1.67 -> 1.70
Date: Tue, 23 Apr 2024 16:48:05 +0000
Message-ID: <300551.c2072909124@nixpkgs.nixlore.dev>
In-Reply-To: <300551@nixpkgs.nixlore.dev>
References: <300551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300551#issuecomment-2072909124
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there was a mistake in the force push just now — the fetchzip change was squashed into the update rather than the refactor, and the update also has some whitespace changes that look like they were meant to be in the refactor commit.  But once that's fixed it LGTM.
