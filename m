From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: Add option to build with Lua support
Date: Tue, 08 Jul 2025 15:11:24 +0000
Message-ID: <423209.c3049350252@nixpkgs.nixlore.dev>
In-Reply-To: <423209@nixpkgs.nixlore.dev>
References: <423209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423209#issuecomment-3049350252
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua support was merged into https://github.com/rakshasa/rtorrent/pull/1380/ (maybe I should have linked to it initially, but there is no description there), and got into `rtorrent` 0.15.2. Technically, `witnLua` already can be added to build with the functionality.

https://github.com/rakshasa/rtorrent/pull/1520 only makes additions / corrections, but we can wait until it gets merged.
