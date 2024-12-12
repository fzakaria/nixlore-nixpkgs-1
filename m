From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Thu, 12 Dec 2024 02:01:26 +0000
Message-ID: <357053.c2537585367@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2537585367
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also consider somehow making the distinction between "version needed for eval" and "version needed for building", because we'll leave the former at 2.3, but the latter will be 2.15.

I'm pretty opposed to this split. It's not clear to me it provides any value. The Nix deprecation story is messy enough as it is. If we bump lib/minver.nix, it should be a thorough bump, I think.

For another thread/PR, though, I suppose.
