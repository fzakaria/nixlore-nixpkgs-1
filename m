From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.system76: 1.0.16 -> 1.0.17
Date: Tue, 17 Dec 2024 14:17:13 +0000
Message-ID: <365787.c2548581242@nixpkgs.nixlore.dev>
In-Reply-To: <365787@nixpkgs.nixlore.dev>
References: <365787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365787#issuecomment-2548581242
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the following to test:

1. Clone the repo
2. Set my kernel to latest
3. Run this command:

`sudo nixos-rebuild -I nixpkgs=/absolute/path/to/your/nixpkgs test`

I still see the failed to build message for linux 6.12.4.
