From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraria: Support running TShock instead
Date: Sat, 10 May 2025 14:29:22 +0000
Message-ID: <405322.c2868910920@nixpkgs.nixlore.dev>
In-Reply-To: <405322@nixpkgs.nixlore.dev>
References: <405322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405322#issuecomment-2868910920
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, TShock seems to work with the `-config /path/to/config.txt` approach as well.

Edit: `port` doesn't work, and I assume neither does `maxplayers`, since those are also in `tshock/config.json`
