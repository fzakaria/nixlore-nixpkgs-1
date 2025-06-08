From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: Migrate from nodePackages
Date: Sun, 08 Jun 2025 21:20:56 +0000
Message-ID: <412589.c2954281637@nixpkgs.nixlore.dev>
In-Reply-To: <412589@nixpkgs.nixlore.dev>
References: <412589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412589#issuecomment-2954281637
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/862s3n6ax7b84syggc56w84l2dxkwzga-prettier-3.5.3/README.md is the Prettier readme, so if anything it should be removed from vimPlugins.telescope-fzf-native-nvim.

They don't have the same readme file (the readme in `telescope-fzf-native-nvim` is for `telescope-fzf-native-nvim`, not `prettier`). Just their paths collide.
