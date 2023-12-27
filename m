From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix source download
Date: Wed, 27 Dec 2023 21:48:00 +0000
Message-ID: <277064.c1870647562@nixpkgs.nixlore.dev>
In-Reply-To: <277064@nixpkgs.nixlore.dev>
References: <277064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277064#issuecomment-1870647562
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, ofborg still uses 22.05: https://github.com/NixOS/ofborg/blob/released/flake.nix#L4 . So what would be the proposed way to handle this if we can't fix 22.05 in nixpkgs?

I'd primarily suggest working towards upgrading OfBorg to supported NixOS release.  EDIT: though I don't know why exactly the old PHP is needed there, etc.
