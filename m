From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-on-whales: Fix pydantic dependency check
Date: Sun, 16 Feb 2025 03:42:29 +0000
Message-ID: <382451.c2661222366@nixpkgs.nixlore.dev>
In-Reply-To: <382451@nixpkgs.nixlore.dev>
References: <382451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382451#issuecomment-2661222366
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #382206 this is a build failure only in the closure of `dbx` which overrides `{ pydantic = pydantic_1; }` in `pythonPackages`, so  it might be better to fix `dbx` in some other way.

If this PR is in fact needed then it needs to be retargeted to `staging` as it's a mass rebuild. Would suggest clsoing and making a new PR in that case to avoid risk of a mass ping.
