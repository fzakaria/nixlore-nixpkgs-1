From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2025-04-16 -> 0-unstable-2025-05-01
Date: Mon, 26 May 2025 04:25:50 +0000
Message-ID: <402081.c2908481847@nixpkgs.nixlore.dev>
In-Reply-To: <402081@nixpkgs.nixlore.dev>
References: <402081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402081#issuecomment-2908481847
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably handle those psql deprecation warnings sometime upstream. The change inside is small and I don't see much risk, so optimistically merging this without much local testing. Pretty sure this is tested on h.n.o as well without too much issues.
