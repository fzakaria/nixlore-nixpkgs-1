From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uinput: set a static GID for the uinput group
Date: Fri, 20 Dec 2024 23:59:10 +0000
Message-ID: <333762.c2557895451@nixpkgs.nixlore.dev>
In-Reply-To: <333762@nixpkgs.nixlore.dev>
References: <333762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333762#issuecomment-2557895451
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... Why did we do this? We've been trying to love *away* from static IDs for years now.

Are we? I wasn't aware of that.

I know that DynamicUser is preferable where possible, but for services where we cannot use that, it's really annoying to have dynamic uids/gids that aren't consistent across machines.
