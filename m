From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: use PATH to search for binaries instead of hard-coding store paths
Date: Wed, 02 Jul 2025 14:16:27 +0000
Message-ID: <350199.rc2180181894@nixpkgs.nixlore.dev>
In-Reply-To: <350199.rc2173824828@nixpkgs.nixlore.dev>
References: <350199@nixpkgs.nixlore.dev> <350199.rc2173824828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350199#discussion_r2180181894
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/env-paths.patch b/pkgs/tools/networking/networkmanager/env-paths.patch

I think your more [minimal approach](https://github.com/NixOS/nixpkgs/pull/421042) to just remove `openconnect` makes a lot of sense for now!

I'll take another look if upstream is interested in the path-based approach when I get the time.
