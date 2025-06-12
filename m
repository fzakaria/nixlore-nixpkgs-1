From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jsonfly-nvim: 2024-09-30 -> 2025-06-07
Date: Thu, 12 Jun 2025 11:19:46 +0000
Message-ID: <415792.r2920639678@nixpkgs.nixlore.dev>
In-Reply-To: <415792@nixpkgs.nixlore.dev>
References: <415792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415792#pullrequestreview-2920639678
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. For future reference, please use the guidelines outlined in the NixOS manual: https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs.
2. Please place all non-GitHub plugins in `pkgs/applications/editors/vim/plugins/non-generated/`. This will simplify the process when we implement meta-information fetching, as it's much easier to manage for a single platform (and there are only a few dozen non-GitHub plugins).
