From: "j1nxie" <j1nxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Wed, 20 Mar 2024 10:54:07 +0000
Message-ID: <297152.c2009270845@nixpkgs.nixlore.dev>
In-Reply-To: <297152@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#issuecomment-2009270845
X-GitHub-Login: j1nxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See my above comments

also added `meta.platforms` if you missed it, according to the guidelines i'm supposed to set it to `lib.platforms.all`  and tag `badPlatforms` for platforms that won't build - i pre-emptively tagged all darwin platforms as `meta.badPlatforms` since the original repo does not mention building on darwin and i don't have a machine to test sadly.
