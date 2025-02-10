From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp: Couldn't register callback via update-desktop-database: No such file or directory (os error 2)
Date: Mon, 10 Feb 2025 21:10:52 +0000
Message-ID: <375347.c2649248616@nixpkgs.nixlore.dev>
In-Reply-To: <375347@nixpkgs.nixlore.dev>
References: <375347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375347#issuecomment-2649248616
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into this and fixed it, I think an easy fix is to install `desktop-file-utils`, which provides that binary that you are missing.

Maybe in the future enabling cloudflare-warp could include that package as well 🤔

I'm not sure if that's actually the fix since I did this a couple of months ago so I don't remember quite well.

Hope it's useful
