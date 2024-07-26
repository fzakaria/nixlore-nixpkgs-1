From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.trfl: remove
Date: Fri, 26 Jul 2024 15:50:21 +0000
Message-ID: <329976.c2253040292@nixpkgs.nixlore.dev>
In-Reply-To: <329976@nixpkgs.nixlore.dev>
References: <329976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329976#issuecomment-2253040292
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still used by `python3Packages.bsuite`, which is used by `python3Packages.dm-haiku` (and `python3Packages.shimmy`), which is used by a bunch of stuff. We’ll have to decide what to do about those before committing to this.
