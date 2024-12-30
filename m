From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.orbax-checkpoint: 0.6.4 -> 0.10.2
Date: Mon, 30 Dec 2024 00:28:42 +0000
Message-ID: <347112.rc1899220038@nixpkgs.nixlore.dev>
In-Reply-To: <347112.patch.8fcee6fad69a@nixpkgs.nixlore.dev>
References: <347112@nixpkgs.nixlore.dev> <347112.patch.8fcee6fad69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347112#discussion_r1899220038
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix

We could remove `importlib-resources` and `jaxlib` from dependencies.
Besides this LGTM.
