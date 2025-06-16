From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix switch inside a path symlinked to nix store
Date: Mon, 16 Jun 2025 12:01:01 +0000
Message-ID: <417191.c2976312254@nixpkgs.nixlore.dev>
In-Reply-To: <417191@nixpkgs.nixlore.dev>
References: <417191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417191#issuecomment-2976312254
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly, "does the symlink I got back have a `boot.json` file in it? If not, bail." still seems like the best ease vs. cleanliness tradeoff here to me.

Do we always have a bootspec though?

And if you want to implement this, sure, I find no issue. I am not really familiar with the bootspec to know what to do here.
