From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] format and sort top-level/python-packages.nix
Date: Mon, 24 Mar 2025 15:33:30 +0000
Message-ID: <392723.c2748545776@nixpkgs.nixlore.dev>
In-Reply-To: <392723@nixpkgs.nixlore.dev>
References: <392723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392723#issuecomment-2748545776
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we add the git-blame-ignores on release, too?

I'm not sure what the convention here is. It's unlikely to cause conflicts, because those are always added in separate commits and never make sense to backport 1:1. So we could as well add them. But it would probably not give us much if that's not done for other commits like that, too.

@infinisil WDYT?
