From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update: init
Date: Wed, 03 Jul 2024 20:48:38 +0000
Message-ID: <283229.rc1664775754@nixpkgs.nixlore.dev>
In-Reply-To: <283229.patch.2233825b9da5@nixpkgs.nixlore.dev>
References: <283229@nixpkgs.nixlore.dev> <283229.patch.2233825b9da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283229#discussion_r1664775754
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update b/maintainers/scripts/update

This adds a third layer while keeping the ugly Nix argument syntax. I wonder if we should not instead fold `update.nix` into `update.py`.
