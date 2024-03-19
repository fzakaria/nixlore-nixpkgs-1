From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.1
Date: Tue, 19 Mar 2024 17:17:05 +0000
Message-ID: <292320.c2007727787@nixpkgs.nixlore.dev>
In-Reply-To: <292320@nixpkgs.nixlore.dev>
References: <292320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292320#issuecomment-2007727787
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `findmnt -no SOURCE "/etc/localtime"` fails as /etc/localtime does not exist on NixOS by default. [89luca89/distrobox#1296](https://github.com/89luca89/distrobox/pull/1296) fixes this.

Can confirm the patch fixes the bug and everything works as expected now.
