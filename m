From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.1
Date: Tue, 19 Mar 2024 14:26:19 +0000
Message-ID: <292320.c2007326444@nixpkgs.nixlore.dev>
In-Reply-To: <292320@nixpkgs.nixlore.dev>
References: <292320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292320#issuecomment-2007326444
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`findmnt -no SOURCE "/etc/localtime"` fails as /etc/localtime does not exist on NixOS by default. https://github.com/89luca89/distrobox/pull/1296 fixes this.
