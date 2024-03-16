From: "heyzec" <heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: add partlabel option
Date: Sat, 16 Mar 2024 15:04:19 +0000
Message-ID: <296438.c2002013623@nixpkgs.nixlore.dev>
In-Reply-To: <296438@nixpkgs.nixlore.dev>
References: <296438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296438#issuecomment-2002013623
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One concern I have about this change is that it raises the question of whether or not the remaining `/dev/disk/by-*` (e.g. `uuid`, `partuuid`) should also have their corresponding options. I may be missing out some earlier rationale for only adding the `label` -> `/dev/disk/by-label` abstraction and leaving out the rest.

We can also forgo adding this option and instead address the confusion of the options with clearer descriptions.
