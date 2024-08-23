From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylance: 0.15.0 -> 0.16.1, python312Packages:lancedb: 0.11.0 -> 0.12.0
Date: Fri, 23 Aug 2024 23:37:18 +0000
Message-ID: <334408.rc1729608251@nixpkgs.nixlore.dev>
In-Reply-To: <334408.patch.fe9672d24ed3@nixpkgs.nixlore.dev>
References: <334408@nixpkgs.nixlore.dev> <334408.patch.fe9672d24ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334408#discussion_r1729608251
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylance/update.sh b/pkgs/development/python-modules/pylance/update.sh

I have added a new feature to nix-update to generate Cargo.lock, so you can use it if needed.
https://github.com/Mic92/nix-update/releases/tag/1.5.0
