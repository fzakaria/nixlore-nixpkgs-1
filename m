From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix cross for FreeBSD
Date: Sun, 09 Mar 2025 12:12:23 +0000
Message-ID: <387727.c2708826338@nixpkgs.nixlore.dev>
In-Reply-To: <387727@nixpkgs.nixlore.dev>
References: <387727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387727#issuecomment-2708826338
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed all the issues that don't require rewriting pg_config.

One other things that comes to mind: The separate `libpq` package probably deals with the same problem. Did you try building and using in downstream dependencies, yet?

Ofc, if those dependencies behave well, they will use pkg-config and don't need pg_config. But not all do...
