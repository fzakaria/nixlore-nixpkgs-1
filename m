From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 9.0.2 -> 9.1.0
Date: Sat, 31 Aug 2024 19:46:34 +0000
Message-ID: <338598.c2323027254@nixpkgs.nixlore.dev>
In-Reply-To: <338598@nixpkgs.nixlore.dev>
References: <338598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338598#issuecomment-2323027254
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it. Upstream only support alive macOS releases and aggressively remove conditionals, so I’ve bumped to their (effective) requirements rather than vendoring a bunch more patches to revert their changes and potentially remove features.
