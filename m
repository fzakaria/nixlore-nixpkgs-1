From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] teleport_17: 17.5.3 -> 17.5.4; teleport_16: 16.5.11 -> 16.5.13
Date: Tue, 15 Jul 2025 16:01:34 +0000
Message-ID: <423289.c3074259776@nixpkgs.nixlore.dev>
In-Reply-To: <423289@nixpkgs.nixlore.dev>
References: <423289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423289#issuecomment-3074259776
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is no reason to assume that this hash is consistent on the release branch right now and the inconsistencies only introduced here, I think we should merge this with the current hash. That's no worse than what we already have, I think.

The "other" hash was only observed in a GHA run, so far. Everybody else had the hash that is currently in the code. Once this hits hydra (and assuming that hydra will be able to build it), this hash will then substitute the same FOD for everyone.

Thus, we should not block this PR on the instability of the fetcher. Any objection to merging, anyone?
