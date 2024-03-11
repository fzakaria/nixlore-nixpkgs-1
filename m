From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lua51Packages.nfd` is broken
Date: Mon, 11 Mar 2024 16:39:30 +0000
Message-ID: <295022.c1988891421@nixpkgs.nixlore.dev>
In-Reply-To: <295022@nixpkgs.nixlore.dev>
References: <295022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295022#issuecomment-1988891421
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you provide a replication command that doesn't involve re-downloading the entirety of nixpkgs? i'm dealing with rural internet here.

If you have a clone of nixpkgs from within 2 to 3 weeks or so, I think you would be able to reproduce the bug with that clone.

> `pkgs.lua` is an alias for `pkgs.lua5_2`. it should not be mixed with `lua51Packages`.

I am using `lua51Packages.lua` to ensure that I am using lua 5.1. This is because nfd only works on lua 5.1.
