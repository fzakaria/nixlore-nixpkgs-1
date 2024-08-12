From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mealie failing to launch with `PermissionError: [Errno 13] Permission denied: '/run/secrets'` after updating to 1.9.0
Date: Mon, 12 Aug 2024 15:14:10 +0000
Message-ID: <321623.c2284251989@nixpkgs.nixlore.dev>
In-Reply-To: <321623@nixpkgs.nixlore.dev>
References: <321623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321623#issuecomment-2284251989
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mealie-recipes/mealie/pull/4002 has been merged and should be out in the next release.

In the meantime, we can pull in [the upstream patch](https://github.com/mealie-recipes/mealie/commit/65ece35966120479db903785b22e9f2645f72aa4) to the currently available v1.11.0 to fix the bug. I'll create a PR for this.
