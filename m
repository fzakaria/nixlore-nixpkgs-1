From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox: 3.6.3 -> 3.6.6
Date: Mon, 23 Oct 2023 15:36:45 +0000
Message-ID: <261812.c1775478220@nixpkgs.nixlore.dev>
In-Reply-To: <261812@nixpkgs.nixlore.dev>
References: <261812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261812#issuecomment-1775478220
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic build only provides `psycopg2`, but netbox requires `psycopg` since 3.6.

https://github.com/netbox-community/netbox/commit/69b818ed33e0779e147af3824db49f0d8c9b7440
