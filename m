From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wandb: 0.16.0 -> 0.16.2
Date: Sun, 14 Jan 2024 03:05:04 +0000
Message-ID: <280172.c1890831751@nixpkgs.nixlore.dev>
In-Reply-To: <280172@nixpkgs.nixlore.dev>
References: <280172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280172#issuecomment-1890831751
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-updates merged into master and wandb is broken.
It looks like it needs to fix disabledTestPaths and so on.
Here is the log. https://gist.github.com/natsukium/597ec4ae43b71e56fd632ea969743614
