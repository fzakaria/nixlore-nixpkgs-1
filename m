From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 09:03:40 +0000
Message-ID: <406283.c2871650119@nixpkgs.nixlore.dev>
In-Reply-To: <406283@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#issuecomment-2871650119
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please target staging-next.

Is that really necessary for a minor package bump that affects 19 packages?

Sure, we wouldn't need to relax the dependencies if the PR targeted staging _(EDIT: or staging-next)_, but I'm not convinced that is worth it to block the PR from reaching master for the rest of this staging cycle.

Especially when the only reason is an overzealous version range for a dependency that is apparently only used for a single annotation.
